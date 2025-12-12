From: "MaxCan-Code" <MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyalog: 19.0.50027 -> 20.0.52753
Date: Fri, 12 Dec 2025 00:26:00 +0000
Message-ID: <469934.rc2612471833@nixpkgs.nixlore.dev>
In-Reply-To: <469934.rc2611952078@nixpkgs.nixlore.dev>
References: <469934@nixpkgs.nixlore.dev> <469934.rc2611952078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469934#discussion_r2612471833
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
> @@ -149,9 +180,6 @@ stdenv.mkDerivation (finalAttrs: {
>      for exec in "dyalog" "dyalog.rt"; do
>          patchelf ${dyalogHome}/$exec --add-needed libncurses.so
>      done
> -  ''
> -  + lib.optionalString htmlRendererSupport ''
> -    patchelf ${dyalogHome}/libcef.so --add-needed libudev.so --add-needed libGL.so

Got it again. My steps:
1. Launch mapl with Ride
2. `]HTML 'nixos.org'`
3. Launch mapl on command line
