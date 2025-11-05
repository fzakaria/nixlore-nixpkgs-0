From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 12:57:15 +0000
Message-ID: <458083.rc2494366469@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2494351344@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2494351344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494366469
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -197,6 +197,8 @@ stdenv.mkDerivation (finalAttrs: {
>        buildPhase = ''
>          runHook preBuild
>  
> +        export CXX="$CC"

set by default. I removed this line
