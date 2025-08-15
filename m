From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.22-unstable-2025-12-30
Date: Fri, 15 Aug 2025 23:14:01 +0000
Message-ID: <432618.rc2280014245@nixpkgs.nixlore.dev>
In-Reply-To: <432618.rc2269800802@nixpkgs.nixlore.dev>
References: <432618@nixpkgs.nixlore.dev> <432618.rc2269800802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432618#discussion_r2280014245
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -5,19 +5,22 @@
> [...]
>  }:
> +let
> +  commit = "db21acd3cb24893315dd601484c7d40689589e9a";
> +in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "starpls";
> -  version = "0.1.21";
> +  version = "0.1.22+${lib.strings.substring 0 5 commit}";

I changed it accordingly already -- thank you for the link though.
