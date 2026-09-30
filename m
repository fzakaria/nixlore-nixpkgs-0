From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbuculum: fix build with gcc-16
Date: Wed, 30 Sep 2026 17:08:34 +0000
Message-ID: <568724.rc4147254435@nixpkgs.nixlore.dev>
In-Reply-To: <568724.rc4147220604@nixpkgs.nixlore.dev>
References: <568724@nixpkgs.nixlore.dev> <568724.rc4147220604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568724#discussion_r4147254435
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbuculum/package.nix b/pkgs/by-name/or/orbuculum/package.nix
> @@ -39,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> -  # fix build w/ glibc-2.44
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
> +  # fix build w/ glibc-2.44, gcc-14

:man_facepalming: thanks for the catch!  I updated the PR with these changes.
