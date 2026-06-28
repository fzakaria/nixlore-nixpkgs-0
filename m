From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 21:03:03 +0000
Message-ID: <534604.rc3488532565@nixpkgs.nixlore.dev>
In-Reply-To: <534604.patch.c57504fe36dd@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev> <534604.patch.c57504fe36dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#discussion_r3488532565
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
> @@ -14,17 +14,18 @@
> [...]
>    withGtk ? false,
> +  nix-update-script,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "pktgen";
> -  version = "24.10.3";
> +  version = "26.03.0";

same
