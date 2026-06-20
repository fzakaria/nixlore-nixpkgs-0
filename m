From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.5.4 -> 2.5.5
Date: Sat, 20 Jun 2026 13:32:53 +0000
Message-ID: <533187.r4537697418@nixpkgs.nixlore.dev>
In-Reply-To: <533187@nixpkgs.nixlore.dev>
References: <533187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533187#pullrequestreview-4537697418
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs#package-updates

Everything below built/tested on `x86_64-linux` inside a current NixOS 26.05 (with PulseAudio) , after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/533187/commits/90160343a11674115ca07e06e35adb8dfea863ba) together with [a previous update waiting in `staging`](https://github.com/NixOS/nixpkgs/pull/511475/commits/95f82fa6e711b63f1b94ba2b30ba9bfd0f2e46ca) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f).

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

More:

- [x] `fluidsynth` plays MIDI file from command line
- [x] `scummvm` plays MIDI game music
- [x] `openttd` plays background music
- [x] `vlc` plays MIDI file

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
