From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.4.8 -> 2.5.0
Date: Sun, 26 Oct 2025 19:45:29 +0000
Message-ID: <453536.r3381376240@nixpkgs.nixlore.dev>
In-Reply-To: <453536@nixpkgs.nixlore.dev>
References: <453536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453536#pullrequestreview-3381376240
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/01f116e4df6a15f4ccdffb1bcd41096869fb385c/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More, tested after cherry-picking the commit onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/01f116e4df6a15f4ccdffb1bcd41096869fb385c) and [fixing the source hash](https://github.com/NixOS/nixpkgs/pull/453536#issuecomment-3444912938):

- [x] license still matches upstream
- [x] `fluidsynth` plays MIDI file from command line

##### Possible improvements

*   The commit message should contain an empty line between the commit message headline and the remaining text.
*   The source hash does not match, [as already noted by @trofi](https://github.com/NixOS/nixpkgs/pull/453536#issuecomment-3444912938)
*   While this is not a nitpick, I also consider it very much not blocking: According to the [version tag](https://github.com/FluidSynth/fluidsynth/releases/tag/v2.5.0), "Support for GLib and libinstpatch is hereby deprecated.".  So `glib` dependency should probably be removed/replaced sooner or later.  Just removing it doesn't work, however, and I don't know how to fix that.  So maybe that's up for another pull request.
