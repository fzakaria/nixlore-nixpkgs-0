From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 21:02:52 +0000
Message-ID: <534604.rc3488532356@nixpkgs.nixlore.dev>
In-Reply-To: <534604.patch.58d658e12082@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev> <534604.patch.58d658e12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#discussion_r3488532356
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
> @@ -70,11 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://www.opendataplane.org";
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.linux;
> -    maintainers = [ lib.maintainers.abuibrahim ];
> +    maintainers = with lib.maintainers; [
> +      abuibrahim
> +      stepbrobd
> +    ];

Needs to be in a dedicated commit: `odp-dpdk: add stepbrodb to maintainers`.
