From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: add patch to make alvr work with steam bubblewrap
Date: Tue, 14 Apr 2026 17:08:50 +0000
Message-ID: <508409.rc3081179541@nixpkgs.nixlore.dev>
In-Reply-To: <508409.rc3079121774@nixpkgs.nixlore.dev>
References: <508409@nixpkgs.nixlore.dev> <508409.rc3079121774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508409#discussion_r3081179541
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -59,6 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        ffmpeg = lib.getDev ffmpeg_7;
>        x264 = lib.getDev x264;
>      })
> +    (fetchpatch {
> +      url = "https://github.com/eyJhb/ALVR/commit/7eea6d6bc936c6b2996134e2e528a8fba9c1a3c7.patch";

Fixed :)
