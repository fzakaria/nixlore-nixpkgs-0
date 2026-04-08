From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_8: 8.0.1 -> 8.1
Date: Wed, 08 Apr 2026 09:47:57 +0000
Message-ID: <501631.rc3050519170@nixpkgs.nixlore.dev>
In-Reply-To: <501631.patch.4dfc641c2f06@nixpkgs.nixlore.dev>
References: <501631@nixpkgs.nixlore.dev> <501631.patch.4dfc641c2f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501631#discussion_r3050519170
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -450,7 +450,7 @@ stdenv.mkDerivation (
>            hash = "sha256-l1t4LcUDSW757diNu69NzvjenW5Mxb5aYtXz64Yl9gs=";
>          })
>        ]
> -      ++ optionals (lib.versionAtLeast version "5.1") [
> +      ++ optionals (lib.versionAtLeast version "5.1" && lib.versionOlder version "8.1") [
>          ./nvccflags-cpp14.patch

This patch should still be applied to ffmpeg 8.1.
