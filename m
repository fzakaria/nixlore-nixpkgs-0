From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: fix patch hash
Date: Thu, 05 Nov 2026 10:57:04 +0000
Message-ID: <583143.rc4479575482@nixpkgs.nixlore.dev>
In-Reply-To: <583143.rc4475914198@nixpkgs.nixlore.dev>
References: <583143@nixpkgs.nixlore.dev> <583143.rc4475914198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583143#discussion_r4479575482
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -523,7 +523,7 @@ stdenv.mkDerivation (
>          (fetchpatch2 {
>            name = "openapv-1.1-compat.patch";
>            url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.patch";

anubis does not trigger for curl user agents by default, afaik.
