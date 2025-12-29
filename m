From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezgzip: init at 0.2.3
Date: Mon, 29 Dec 2025 08:44:47 +0000
Message-ID: <474699.rc2650473372@nixpkgs.nixlore.dev>
In-Reply-To: <474699.patch.647c096395e1@nixpkgs.nixlore.dev>
References: <474699@nixpkgs.nixlore.dev> <474699.patch.647c096395e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474699#discussion_r2650473372
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezgzip/default.nix b/pkgs/development/ocaml-modules/ezgzip/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +  checkInputs = [
> +    alcotest
> +    qcheck
> +  ];
> +  doCheck = true;
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;

```suggestion
    homepage = "https://github.com/hcarty/ezgzip";
```
