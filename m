From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Thu, 06 Aug 2026 20:12:15 +0000
Message-ID: <549380.rc3731630610@nixpkgs.nixlore.dev>
In-Reply-To: <549380.patch.e8fe92da9420@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev> <549380.patch.e8fe92da9420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#discussion_r3731630610
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipfetch/package.nix b/pkgs/by-name/ip/ipfetch/package.nix
> @@ -2,44 +2,33 @@
> [...]
>    fetchFromGitHub,
> -  bash,
> -  wget,
> -  makeWrapper,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

i think we can remove `finalAttrs` as there's nothing referencing it anyway.
