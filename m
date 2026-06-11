From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 09:59:12 +0000
Message-ID: <530106.c4679374812@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4679374812
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `nixosTests.gnome`
- [x] `nixosTests.rtkit`
- [x] `nixosTests.networking`
- [x] `nixosTests.lomiri` ~~consistently times out at polkit agent things~~ (replaced pkexec with run0)
- [ ] `nixosTests.nixos-rebuild-target-host`: ~~**FAILS**, worked in https://github.com/NixOS/nixpkgs/pull/512018. Seems *something* broke here.~~ regressed in https://github.com/NixOS/nixpkgs/pull/518544
- [x] `nixosTests.switchTest`
- [x] `nixosTests.udisks2`
- [ ] `nixosTests.pam-u2f-polkit`: failed, broken qemu overrides
- [x] `nixosTests.startx`
- [x] `nixosTests.cosmic` ~~login somehow times out, not sure what is wrong~~
- [x] `nixosTests.tuned`
- [x] `nixosTests.xfce`
- [x] `nixosTests.cinnamon`
- [x] `nixosTests.plasma6`
