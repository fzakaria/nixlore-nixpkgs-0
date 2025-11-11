From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.5.0 -> 2.5.1
Date: Tue, 11 Nov 2025 16:37:30 +0000
Message-ID: <460469.r3448952196@nixpkgs.nixlore.dev>
In-Reply-To: <460469@nixpkgs.nixlore.dev>
References: <460469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460469#pullrequestreview-3448952196
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/b6a8526db03f735b89dd5ff348f53f752e7ddc8e/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More, tested after cherry-picking the commit (and https://github.com/NixOS/nixpkgs/pull/453536 ) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/b6a8526db03f735b89dd5ff348f53f752e7ddc8e), on a NixOS 25.05 machine with PulseAudio:

- [x] license still matches upstream
- [x] `fluidsynth` plays MIDI file from command line
- [x] `scummvm` plays MIDI game music
- [x] `openttd` plays background music
- [x] `vlc` plays MIDI file

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
