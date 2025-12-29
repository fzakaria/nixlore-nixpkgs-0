From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezgzip: init at 0.2.3
Date: Mon, 29 Dec 2025 08:43:25 +0000
Message-ID: <474699.rc2650471233@nixpkgs.nixlore.dev>
In-Reply-To: <474699.patch.647c096395e1@nixpkgs.nixlore.dev>
References: <474699@nixpkgs.nixlore.dev> <474699.patch.647c096395e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474699#discussion_r2650471233
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezgzip/default.nix b/pkgs/development/ocaml-modules/ezgzip/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  qcheck,
> +  rresult,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "ezgzip";
> +  version = "0.2.3";
> +  minimalOCamlVersion = "4.03.0";

```suggestion
```

This redundant line can be removed.
