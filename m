From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Mon, 06 Apr 2026 08:03:22 +0000
Message-ID: <506231.rc3038495606@nixpkgs.nixlore.dev>
In-Reply-To: <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3038495606
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    (lib.cmakeBool "SDLMIXER_VORBIS_STB" false)
> +
> +    (lib.cmakeBool "SDLMIXER_OPUS" true)
> +    (lib.cmakeBool "SDLMIXER_GME" true)
> +    (lib.cmakeBool "SDLMIXER_MOD_XMP" true)
> +    (lib.cmakeBool "SDLMIXER_WAVPACK" true)
> +    (lib.cmakeBool "SDLMIXER_MIDI_FLUIDSYNTH" true)
> +    (lib.cmakeBool "SDLMIXER_MIDI_TIMIDITY" true)

All of these are true by default, I wouldn't specify them.
```suggestion
```
