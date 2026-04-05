From: "jujb233" <jujb233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sun, 05 Apr 2026 01:37:16 +0000
Message-ID: <506231.rc3036269685@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3035964296@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3035964296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3036269685
X-GitHub-Login: jujb233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    # Prefer system codec libraries over built-in single-header decoders.
> +    (lib.cmakeBool "SDLMIXER_FLAC_LIBFLAC" true)
> +    (lib.cmakeBool "SDLMIXER_FLAC_DRFLAC" false)
> +    (lib.cmakeBool "SDLMIXER_MP3_MPG123" true)
> +    (lib.cmakeBool "SDLMIXER_MP3_DRMP3" false)
> +    (lib.cmakeBool "SDLMIXER_VORBIS_VORBISFILE" true)
> +    (lib.cmakeBool "SDLMIXER_VORBIS_STB" false)

Thanks for your suggestion.I've added the comments.In commit a060124.
