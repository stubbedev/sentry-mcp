{
  perSystem = { pkgs, self', ... }: {
    devShells.default = pkgs.mkShell {
      inputsFrom = [ self'.packages.default ];
      packages = [ pkgs.gopls pkgs.gotools pkgs.just pkgs.nodejs_24 ];
    };

    formatter = pkgs.nixpkgs-fmt;
  };
}
