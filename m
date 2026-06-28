From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 21:03:07 +0000
Message-ID: <534604.rc3488532641@nixpkgs.nixlore.dev>
In-Reply-To: <534604.patch.c57504fe36dd@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev> <534604.patch.c57504fe36dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#discussion_r3488532641
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
> @@ -66,11 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.bsdOriginal;
>      platforms = lib.platforms.linux;
> -    maintainers = [ lib.maintainers.abuibrahim ];
> +    maintainers = with lib.maintainers; [
> +      abuibrahim
> +      stepbrobd
> +    ];
>    };

same
