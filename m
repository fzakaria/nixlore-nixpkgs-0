From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Thu, 29 Jan 2026 20:37:35 +0000
Message-ID: <469315.rc2743431668@nixpkgs.nixlore.dev>
In-Reply-To: <469315.patch.6ef4af902bf6@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev> <469315.patch.6ef4af902bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#discussion_r2743431668
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/brave.nix b/nixos/modules/programs/brave.nix
> @@ -0,0 +1,125 @@
> [...]
> +    };
> +
> +    policies = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.attrs;
> +      default = { };
> +      description = "Brave-specific policy tree (merged after extraOpts).";
> +      example = {
> +        brave = {

Why have an extra level for `brave` in a brave-specific module?
