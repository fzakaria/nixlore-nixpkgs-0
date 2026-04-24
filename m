From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:39:37 +0000
Message-ID: <511524.rc3137726910@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.bdea40b4edb9@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.bdea40b4edb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137726910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/update.sh b/pkgs/development/lean-modules/update.sh
> @@ -1,30 +1,18 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p nix-update common-updater-scripts curl jq
> +#!nix-shell -i bash -p nix-update curl jq gh nix

```suggestion
#!nix-shell -i bash -p nix-update curl jq gh
```
we already have that
