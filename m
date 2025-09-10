From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gcc:_14_=E2=86=92_15?=
Date: Wed, 10 Sep 2025 19:43:25 +0000
Message-ID: <440456.c3276287729@nixpkgs.nixlore.dev>
In-Reply-To: <440456@nixpkgs.nixlore.dev>
References: <440456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440456#issuecomment-3276287729
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a test build of staging + this PR and found the following regressions.  (It's possible there are false positives that are not caused by this PR, but have independently regressed since nixos-unstable-small where I did my last successful full build.)

- [x] hotdoc https://github.com/NixOS/nixpkgs/pull/446324
- [x] ghc https://github.com/NixOS/nixpkgs/pull/447396
- [x] onnxruntime https://github.com/NixOS/nixpkgs/pull/446136
- [x] liblqr1 https://github.com/NixOS/nixpkgs/pull/446163
- [x] yasm (could not reproduce on master) https://github.com/NixOS/nixpkgs/pull/444163
- [x] rsync https://github.com/NixOS/nixpkgs/pull/442628
- [x] time https://github.com/NixOS/nixpkgs/pull/442631
- [x] freeglut https://github.com/NixOS/nixpkgs/pull/446347
- [x] webrtc-audio-processing_1 https://github.com/NixOS/nixpkgs/pull/444039
- [x] ncompress https://github.com/NixOS/nixpkgs/pull/442637 https://github.com/NixOS/nixpkgs/pull/442638
- [x] grub2_efi https://github.com/NixOS/nixpkgs/pull/445865
- [x] graphite2
- [x] grub2 https://github.com/NixOS/nixpkgs/pull/445865
- [x] db https://github.com/NixOS/nixpkgs/pull/442648 https://github.com/NixOS/nixpkgs/pull/466885
- [x] x265 https://github.com/NixOS/nixpkgs/pull/442632
- [x] mariadb-connector-c https://github.com/NixOS/nixpkgs/pull/442634
- [x] botan2 Dropped: https://github.com/NixOS/nixpkgs/pull/446190
- [x] unixODBCDrivers.sqlite https://github.com/NixOS/nixpkgs/pull/446335
- [x] pkgsStatic.stdenv (built on x86_64-linux by fabianhjr, no further changes needed)
- [ ] pkgsMusl.stdenv
