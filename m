From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 10:21:20 +0000
Message-ID: <436358.rc2296602600@nixpkgs.nixlore.dev>
In-Reply-To: <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296602600
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -1,12 +1,107 @@
> [...]
>    jdk21,
>    jdk23,
>  }:
>  
> -rec {
> -  gen =
> +let
> +  wrapGradle =

No difference between this and the previous version, just moved it to the top to keep things that reference each other close.
