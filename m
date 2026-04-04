From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sat, 04 Apr 2026 19:39:01 +0000
Message-ID: <506231.rc3035964296@nixpkgs.nixlore.dev>
In-Reply-To: <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3035964296
X-GitHub-Login: pbsds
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

please add a comment justifying the ones that are false
