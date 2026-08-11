From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-nova: fix version, use finalAttrs
Date: Tue, 11 Aug 2026 00:47:54 +0000
Message-ID: <546502.rc3754514183@nixpkgs.nixlore.dev>
In-Reply-To: <546502.rc3697213529@nixpkgs.nixlore.dev>
References: <546502@nixpkgs.nixlore.dev> <546502.rc3697213529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546502#discussion_r3754514183
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet-nova/package.nix b/pkgs/by-name/sw/sweet-nova/package.nix
> @@ -5,9 +5,9 @@
>    stdenvNoCC,
>  }:
>  
> -stdenvNoCC.mkDerivation {
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "sweet-nova";
> -  version = "unstable-2023-09-30";
> +  version = "0-unstable-2023-09-30";

A vestige of an older plan.  Fixed.
