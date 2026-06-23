From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Tue, 23 Jun 2026 13:46:00 +0000
Message-ID: <533815.rc3460241457@nixpkgs.nixlore.dev>
In-Reply-To: <533815.rc3457948416@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.rc3457948416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3460241457
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tack.nix b/nixos/modules/programs/tack.nix
> @@ -0,0 +1,29 @@
> [...]
> +    enable = lib.mkEnableOption "tack, flake-like toml nix pins";
> +
> +    package = lib.mkPackageOption pkgs "tack" { };
> +
> +    nixConfTokens = lib.mkEnableOption ''
> +      tack reading `access-tokens` from nix.conf when comparing forge revisions.
> +      off by default.
> +    '';

```
nix-repl> ''
        >   No.
        > ''
"No.\n"
```
But it will add another `"."` after that newline. Either way, best to not use an indented string here.
