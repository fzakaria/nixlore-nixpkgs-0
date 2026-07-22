From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Wed, 22 Jul 2026 13:39:09 +0000
Message-ID: <544196.rc3630680900@nixpkgs.nixlore.dev>
In-Reply-To: <544196.rc3624126201@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev> <544196.rc3624126201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196#discussion_r3630680900
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
> @@ -2,7 +2,7 @@
>    fetchurl,
>    lib,
>    squashfsTools,
> -  stdenv,

Oh! Thank you.
