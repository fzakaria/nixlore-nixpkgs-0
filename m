From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: 3.4.1 -> 3.5.0
Date: Mon, 13 Apr 2026 17:04:04 +0000
Message-ID: <509369.r4100548268@nixpkgs.nixlore.dev>
In-Reply-To: <509369@nixpkgs.nixlore.dev>
References: <509369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509369#pullrequestreview-4100548268
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11, after cherry-picking the commit onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @trofi, [see above](https://github.com/NixOS/nixpkgs/pull/509369#issuecomment-4232708887)*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [ ] license still matches upstream  (*see below*)
- [x] sensors/meters `Memory`, `Swap`, `CPU*`, `DiskIO`, `NetworkIO`, `Battery`, `PressureStallIOFull` all look nice and plausible
- [x] columns `PID`, `USER`, `STARTTIME`, `PERCENT_CPU`, `PERCENT_MEM`, `IO_RATE` all look nice and plausible

##### Possible improvements

The license of `htop` is [GPL2+](https://github.com/htop-dev/htop/tree/3.5.0#license), but our build recipe says `license = lib.licenses.gpl2Only;`.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
