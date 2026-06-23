From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Tue, 23 Jun 2026 07:52:06 +0000
Message-ID: <533815.rc3457948416@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.74b9979f50c2@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.74b9979f50c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3457948416
X-GitHub-Login: HigherOrderLogic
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

Wont this create something like "Whether to enable _\<new line\>_ tack reading..."?
