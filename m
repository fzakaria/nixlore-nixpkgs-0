From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ubase: Init at 0.20
Date: Thu, 16 Oct 2025 12:39:03 +0000
Message-ID: <451932.rc2435758164@nixpkgs.nixlore.dev>
In-Reply-To: <451932.patch.c22b76d76024@nixpkgs.nixlore.dev>
References: <451932@nixpkgs.nixlore.dev> <451932.patch.c22b76d76024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451932#discussion_r2435758164
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ubase/default.nix b/pkgs/development/ocaml-modules/ubase/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-zmYjWEk0r1h87RczCJu2tYlS79F/pAiBt16BplPmA7c=";
> +  };
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Remove accents from utf8 strings";
> +    inherit (ocaml.meta) platforms;

```suggestion
```
This line is not needed: this is the default value set by `buildDunePackage`.
