From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix loongarch64-linux build
Date: Fri, 21 Aug 2026 09:37:15 +0000
Message-ID: <551270.rc3829145224@nixpkgs.nixlore.dev>
In-Reply-To: <551270.rc3827493452@nixpkgs.nixlore.dev>
References: <551270@nixpkgs.nixlore.dev> <551270.rc3827493452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551270#discussion_r3829145224
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -468,6 +468,15 @@ stdenv.mkDerivation (
>        ++ optionals (lib.versionAtLeast version "5.1") [
>          ./nvccflags-cpp14.patch
>        ]
> +      ++ optionals (lib.versionAtLeast version "8.1.2" && stdenv.hostPlatform.isLoongArch64) [

Thanks
