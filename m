From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:47:32 +0000
Message-ID: <439258.rc2359695158@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359609198@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359609198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359695158
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +  minimal ? false,
> +}:
> +
> +# Prebuilt only does native
> +assert stdenv.targetPlatform == stdenv.hostPlatform;
> +
> +let
> +  version = "9.6.6";

Trixie/Forky/Sid is on 9.6.6-4, Experimental on 9.8.4-1~0exp4.
