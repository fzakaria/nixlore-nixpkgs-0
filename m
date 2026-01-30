From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Fri, 30 Jan 2026 11:10:00 +0000
Message-ID: <469315.rc2745754347@nixpkgs.nixlore.dev>
In-Reply-To: <469315.rc2743431668@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev> <469315.rc2743431668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#discussion_r2745754347
X-GitHub-Login: 2hexed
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

Hmmm I'm not sure its been a while since I PR'ed this, I should probably remove this extra level
