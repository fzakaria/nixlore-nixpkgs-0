From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: Fix static build
Date: Mon, 13 Apr 2026 17:02:41 +0000
Message-ID: <507820.r4100539551@nixpkgs.nixlore.dev>
In-Reply-To: <507820@nixpkgs.nixlore.dev>
References: <507820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507820#pullrequestreview-4100539551
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything below built/tested on `x86_64-linux` with `pkgsStatic.htop`, within NixOS 25.11, after cherry-picking the commit onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/4c1018dae018162ec878d42fec712642d214fdfa), and again after cherry-picking https://github.com/NixOS/nixpkgs/pull/509369 on top of it.

##### Reviewed points

- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] sensors/meters `Memory`, `Swap`, `CPU*`, `DiskIO`, `NetworkIO`, `Battery`, `PressureStallIOFull` all look nice and plausible
- [x] columns `PID`, `USER`, `STARTTIME`, `PERCENT_CPU`, `PERCENT_MEM`, `IO_RATE` all look nice and plausible

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
