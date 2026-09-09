From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.triton: 3.7.0 -> 3.7.1; python3Packages.torch: 2.12.0 -> 2.13.0
Date: Wed, 09 Sep 2026 22:59:18 +0000
Message-ID: <533426.rc3973776802@nixpkgs.nixlore.dev>
In-Reply-To: <533426.patch.ab2a71e51a58@nixpkgs.nixlore.dev>
References: <533426@nixpkgs.nixlore.dev> <533426.patch.ab2a71e51a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533426#discussion_r3973776802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -46,17 +66,17 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
>        test/test_encoders.py \
>        --replace-fail \
>          '"ffprobe"' \
> -        '"${lib.getExe' ffmpeg_8 "ffprobe"}"'
> +        '"${lib.getExe' ffmpeg "ffprobe"}"'

We really do not need graphically dependencies here #561750. Not sure if they came with ffmpeg_9 in or why they were missing before.
