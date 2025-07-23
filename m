From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 23 Jul 2025 10:19:13 +0000
Message-ID: <425773.rc2225079514@nixpkgs.nixlore.dev>
In-Reply-To: <425773.rc2217375788@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.rc2217375788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2225079514
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -630,26 +632,17 @@ stdenv.mkDerivation (finalAttrs: {
>        EOF
>      '';
>  
> -  postFixup = ''
> -    # Build the set of output library directories to rpath against
> -    LIBDIRS=""
> -    for output in $(getAllOutputNames); do

Thanks for finding this. I added it as a note to the tracking issue in #205690.
