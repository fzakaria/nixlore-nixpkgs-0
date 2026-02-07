From: "starmaid" <starmaid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: build all debug tools
Date: Sat, 07 Feb 2026 07:47:26 +0000
Message-ID: <487830.rc2777227596@nixpkgs.nixlore.dev>
In-Reply-To: <487830.rc2776978288@nixpkgs.nixlore.dev>
References: <487830@nixpkgs.nixlore.dev> <487830.rc2776978288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487830#discussion_r2777227596
X-GitHub-Login: starmaid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptsd/package.nix b/pkgs/by-name/ip/iptsd/package.nix
> @@ -45,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>      microsoft-gsl
>      spdlog
>      systemd
> +    sdl2-compat
> +    cairomm

The entire list was not sorted alphabetically, so I sorted the dependencies of iptsd alphabetically? Is that appropriate?
