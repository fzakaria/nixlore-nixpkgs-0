From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 42 EOL
Date: Tue, 20 Oct 2026 18:08:21 +0000
Message-ID: <576496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576496
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In about 7 days, we want to remove the source-built electron 42 packaging, and mark the binary version as insecure. The source package cleanup is tracked in #576497.
The following packages are still referencing it:


- [x] actual-client (@PerchunPak) https://github.com/NixOS/nixpkgs/pull/578023
  - no backport needed
- [x] breaktimer (@proitheus) https://github.com/NixOS/nixpkgs/pull/576503
  - no backport needed
- [x] element-desktop (@Ma27 @NickCao @teutat3s @transcaffeine @skowalak) https://github.com/NixOS/nixpkgs/pull/576521
  - [x] backport https://github.com/NixOS/nixpkgs/pull/580679
- [x] ente-desktop (@pinpox @yuyuyureka @Br1ght0ne @wrench-exile-legacy) https://github.com/NixOS/nixpkgs/pull/577268
  - [ ] backport #581187
- [x] freetube (@ryneeverett @cyclic-pentane @ryand56 @SigmaSquadron @ddogfoodd) https://github.com/NixOS/nixpkgs/pull/577099
  - [x] backport https://github.com/NixOS/nixpkgs/pull/581185
- [x] httptoolkit (@TomaSajt) https://github.com/NixOS/nixpkgs/pull/580567
  - [x] backport https://github.com/NixOS/nixpkgs/pull/581174
- [x] ivpn-ui (@kilyanni) https://github.com/NixOS/nixpkgs/pull/577483
  - [x] backport https://github.com/NixOS/nixpkgs/pull/577550
- [x] lx-music-desktop (@StarryReverie) https://github.com/NixOS/nixpkgs/pull/576659
  - [x] backport https://github.com/NixOS/nixpkgs/pull/579419
- [x] losslesscut (@shelvacu @ShamrockLee) https://github.com/NixOS/nixpkgs/pull/578801 https://github.com/NixOS/nixpkgs/pull/578915
  - [ ] backport
- [x] netron (@flokli) https://github.com/NixOS/nixpkgs/pull/577261
  - [x] backport https://github.com/NixOS/nixpkgs/pull/577971
- [x] notion-electron (@Mowerick) https://github.com/NixOS/nixpkgs/pull/576701
  - no backport needed
- [x] pear-desktop (@aacebedo @SuperSandro2000) https://github.com/NixOS/nixpkgs/pull/576890
  - [ ] backport 
- [ ] penpot-desktop (@ntbbloodbath)
  - [ ] backport
- [x] pocket-casts (@yayayayaka) https://github.com/NixOS/nixpkgs/pull/579212
  - [x] backport https://github.com/NixOS/nixpkgs/pull/579421
- [x] podman-desktop 26.05 backport (@booxter) #582495
- [x] rocketchat-desktop (@chvp) https://github.com/NixOS/nixpkgs/pull/579734
  - [ ] backport https://github.com/NixOS/nixpkgs/pull/579774
- [ ] rstudio (@TomaSajt) https://github.com/NixOS/nixpkgs/pull/580261
  - [ ] backport
- [ ] shiru (@naomieow) waiting for upstream
  - [ ] backport
- [x] shogihome (@kachick) https://github.com/NixOS/nixpkgs/pull/576803
  - [x] backport https://github.com/NixOS/nixpkgs/pull/577589
- [ ] stoat-desktop 26.05 backport (@v3rm1n0 @RossSmyth)
- [x] vrcx (@ShyAssassin @ImSapphire) https://github.com/NixOS/nixpkgs/pull/577088
  - [x] backport https://github.com/NixOS/nixpkgs/pull/578406
- [x] zennotes-desktop (@justkrysteq @Br1ght0ne @ad030 @ShowhyT) https://github.com/NixOS/nixpkgs/pull/576796
  - no backport needed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576496
