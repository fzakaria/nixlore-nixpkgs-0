From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Wed, 06 Aug 2025 19:09:14 +0000
Message-ID: <429133.rc2258041610@nixpkgs.nixlore.dev>
In-Reply-To: <429133.rc2258037622@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.rc2258037622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2258041610
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  jdk11,
> +  ant,
> +  makeWrapper,
> +  texinfo,
> +  zip,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

(Remember to adjust the arguments [`{ xyz, stdenv, zyx, }:`] at the top)
