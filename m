From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:30:25 +0000
Message-ID: <451098.rc2423405373@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.b87fcf0b64df@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.b87fcf0b64df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423405373
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstsound/package.nix b/pkgs/by-name/ws/wstsound/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "-DBUILD_EXTRA=ON"
> +  ];
> +
> +  meta = {
> +    description = "Windstille Sound Library";
> +    maintainers = [ lib.maintainers.SchweGELBin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.free;

Remark: `wstsound` has no explicitly stated license, but [most](https://github.com/WindstilleTeam/wstsound/blob/2c7b00dc1af52432185dc28c4ae87c09c9f4f444/extra/wstsound-play.cpp#L5) [of](https://github.com/WindstilleTeam/wstsound/blob/2c7b00dc1af52432185dc28c4ae87c09c9f4f444/include/wstsound/openal_system.hpp#L6) [its](https://github.com/WindstilleTeam/wstsound/blob/2c7b00dc1af52432185dc28c4ae87c09c9f4f444/src/modplug_sound_file.cpp#L5) [source](https://github.com/WindstilleTeam/wstsound/blob/2c7b00dc1af52432185dc28c4ae87c09c9f4f444/src/wav_sound_file.cpp#L5) [files](https://github.com/WindstilleTeam/wstsound/blob/2c7b00dc1af52432185dc28c4ae87c09c9f4f444/test/sound_file_test.cpp#L5) say `gpl3Plus`, so `free` is alright, as `gpl3Plus` would probably be.
