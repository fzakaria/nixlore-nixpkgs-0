From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 25.6.0 -> 26.8.29
Date: Sat, 05 Sep 2026 10:51:48 +0000
Message-ID: <557932.r5120920726@nixpkgs.nixlore.dev>
In-Reply-To: <557932@nixpkgs.nixlore.dev>
References: <557932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557932#pullrequestreview-5120920726
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/801bef6abd86b91e51083066b83fb354a11fc640/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11 (Plasma6/X11/Pulseaudio and using `/run/current-system/sw/bin/mpv` per smplayer settings), after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/557932/commits/bcaf4f900436a3ca2e658073affca9612ff97bbb) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/801bef6abd86b91e51083066b83fb354a11fc640).

##### Reviewed points

- [x] package name fits guidelines  (*unchanged*)
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [ ] license matches upstream
- [x] plays youtube video via command line, with video and audio
- [x] plays mpeg2 video on disk via command line, with video and audio
- [x] changing playback speed works
- [x] `$out/bin/simple_web_server` does what its name says (I don't know what this is good for...)

##### Possible improvements

According to [`smplayer.cpp`](https://github.com/smplayer-dev/smplayer/blob/9f220c00249641be48f862c79798c8044699b5f4/src/smplayer.cpp) and [`Copying.txt`](https://github.com/smplayer-dev/smplayer/blob/9f220c00249641be48f862c79798c8044699b5f4/Copying.txt), the license should probably be changed from `gpl3Plus` to `gpl2Plus`.  But due to the `Plus`, the current value is formally correct, too.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
