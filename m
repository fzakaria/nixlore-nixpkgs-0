From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 41 EOL
Date: Fri, 21 Aug 2026 15:28:21 +0000
Message-ID: <555100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555100
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In about 7 days, we want to remove the source-built electron 41 packaging, and mark the binary version as insecure. The following packages are still referencing it:
The source package cleanup is tracked in #555103

- [x] actual-client (@PerchunPak) #555167
  - no backport needed
- [x] appium-inspector (@nycodeghg) https://github.com/NixOS/nixpkgs/pull/555467
  - [x] backport https://github.com/NixOS/nixpkgs/pull/555974
- [x] bitwarden-desktop (@tree-sapii @amarshall) #555475
  - [x] backport #555496
- [x] breaktimer (@proItheus) #555462
  - no backport needed
- [x] breitbandmessung (@B4dM4n) #555725
  - [x] backport #557100
- [ ] ente-desktop (@pinpox @yuyuyureka @Br1ght0ne) #557792
  - [ ] backport
- [x] feishin (@BatteredBunny @onny @jlbribeiro) #556548
  - [x] backport #557060
- [ ] koodo-reader (@TomaSajt)
  - [ ] backport
- [x] httptoolkit (@TomaSajt) #558526
  - [x] backport #560265
- [x] iptvnator (@SUBHAM-ROY) #555320
  - no backport needed
- [ ] jitsi-meet-electron (@TomaSajt @novmar @ryantm @Lassulus @yayayayaka) #561096
  - [ ] backport
- [x] mailspring (@wrench-exile-legacy) #555732
  - [ ] backport
- [ ] musicfree-desktop (@UlyssesZh)
  - [ ] backport
- [ ] openscreen (@Renna42) #556241
  - [ ] backport
- [x] penpot-desktop (@ntbbloodbath) #555145
  - [x] backport #557057
- [x] picgo (@qrzbing) #556659
  - [x] backport #557077
- [ ] redisinsight (@TomaSajt @Hythera @MiniHarinn @debtquity @kybe236) #555140
  - [ ] backport
- [ ] rstudio (@TomaSajt)
  - [ ] backport
- [x] splayer (@ccicnce113424) #551762
  - [ ] backport #555925
- [x] super-productivity (@pineapplehunter @tebriel) #555963
  - [x] backport #555969
- [ ] t3code (@iamanaws @qweered) #555814
  - [ ] backport
- [x] teams-for-linux (@muscaln @qjoly @chvp @khaneliman @HarisDotParis) #555121
  - [x] backport #555181
- [x] sharedown (unmaintained) #555557
  - [ ] backport #558034
- [ ] solidtime-desktop (@hensoko) #555567
  - [ ] backport
- [x] vrcx (@ShyAssassin @ImSapphire) #555184
  - [x] backport #555516
- [x] ytdownloader (@Holiu618) #555148
  - [ ] backport #558029
- [x] zennotes-desktop (@justkrysteq @Br1ght0ne @ad030 @ShowhyT) #555166
  - no backport needed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555100
