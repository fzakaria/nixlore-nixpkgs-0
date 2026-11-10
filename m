From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: fix patch hash
Date: Tue, 10 Nov 2026 06:32:55 +0000
Message-ID: <583143.rc4521821661@nixpkgs.nixlore.dev>
In-Reply-To: <583143.rc4475914198@nixpkgs.nixlore.dev>
References: <583143@nixpkgs.nixlore.dev> <583143.rc4475914198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583143#discussion_r4521821661
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -523,7 +523,7 @@ stdenv.mkDerivation (
>          (fetchpatch2 {
>            name = "openapv-1.1-compat.patch";
>            url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.patch";

they do not. I'm planning to file an issue about it
