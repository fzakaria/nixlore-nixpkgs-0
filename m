From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:20:05 +0000
Message-ID: <552946.rc4502447422@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502447422
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,322 @@
> [...]
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.jellystat;
> +      defaultText = lib.literalExpression "pkgs.jellystat";
> +      description = "Jellystat package to run.";
> +    };
> +
> +    openFirewall = lib.mkOption {

[`lib.mkEnableOption`](https://noogle.dev/f/lib/mkEnableOption/)
