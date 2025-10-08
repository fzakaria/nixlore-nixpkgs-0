From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Wed, 08 Oct 2025 07:02:47 +0000
Message-ID: <432957.rc2412801898@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410573819@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410573819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2412801898
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,157 @@ let
> [...]
> +
> +        passthru = {
> +          # Attributes to override from passthru
> +          inherit
> +            paths
> +            ;
> +        }
> +        // derivationArgs.passthru or args.passthru or { };

Addressed.
