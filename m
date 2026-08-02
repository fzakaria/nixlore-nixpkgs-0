From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-nova: fix version, use finalAttrs
Date: Sun, 02 Aug 2026 01:27:01 +0000
Message-ID: <546502.rc3697213529@nixpkgs.nixlore.dev>
In-Reply-To: <546502.patch.fd9c13076180@nixpkgs.nixlore.dev>
References: <546502@nixpkgs.nixlore.dev> <546502.patch.fd9c13076180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546502#discussion_r3697213529
X-GitHub-Login: Vonfry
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

Your title updates it to 6.0. But the version is still the old one.
