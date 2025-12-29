From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gdal: init at 0.11.0
Date: Mon, 29 Dec 2025 09:34:30 +0000
Message-ID: <474700.rc2650566562@nixpkgs.nixlore.dev>
In-Reply-To: <474700.patch.ac36ee7906b7@nixpkgs.nixlore.dev>
References: <474700@nixpkgs.nixlore.dev> <474700.patch.ac36ee7906b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474700#discussion_r2650566562
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gdal/default.nix b/pkgs/development/ocaml-modules/gdal/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +  propagatedBuildInputs = [
> +    ctypes-foreign
> +    pkgs.gdal
> +  ];
> +  doCheck = true;
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;

```suggestion
    homepage = "https://github.com/ocaml-gdal/ocaml-gdal";
```
