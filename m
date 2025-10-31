From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Fri, 31 Oct 2025 21:14:22 +0000
Message-ID: <425872.rc2482693688@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2482693688
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  webui = buildNpmPackage {
> +    pname = "booklore-ui";
> +    inherit version;
> +
> +    src = src + "/booklore-ui";
> +
> +    npmFlags = [ "--legacy-peer-deps" ];
> +    npmDepsHash = "sha256-ETzFwSNF+qLuiKdnkwsd9LUqEtNf5fJpgmO4+rfnWr8=";

```suggestion
    npmDepsHash = "sha256-8m+6H1zvwci+SXWh1TkbBl1ljUtkYPWD5TPEj8LCJ1M=";
```
