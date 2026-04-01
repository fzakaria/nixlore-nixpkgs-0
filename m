From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.31 -> 0.3.32
Date: Wed, 01 Apr 2026 12:49:44 +0000
Message-ID: <505666.rc3021893014@nixpkgs.nixlore.dev>
In-Reply-To: <505666.rc3021584977@nixpkgs.nixlore.dev>
References: <505666@nixpkgs.nixlore.dev> <505666.rc3021584977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505666#discussion_r3021893014
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -191,6 +191,13 @@ stdenv.mkDerivation (finalAttrs: {
>      # to config gen so not PRing changes
>      ./cmake-include-fixes.patch
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [

Indeed. The patch is ​​now applied unconditionally.
