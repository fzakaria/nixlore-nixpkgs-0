From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 40 EOL
Date: Thu, 02 Jul 2026 15:40:59 +0000
Message-ID: <537847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537847
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In about 7 days, we want to remove the source-built electron 40 packaging, and mark the binary version as insecure. The following packages are still referencing it:

- [x] breaktimer (@proitheus) https://github.com/NixOS/nixpkgs/pull/537979
  - no backport needed
- [ ] cherry-studio (@xiaoxiangmoe)
  - [ ] backport
- [x] dopamine (@Guanran928 @ern775) https://github.com/NixOS/nixpkgs/pull/538332
  - [ ] backport
- [x] lx-music-desktop (@StarryReverie) https://github.com/NixOS/nixpkgs/pull/538310
  - [x] backport https://github.com/NixOS/nixpkgs/pull/540036
- [x] mattermost-desktop (@jokogr @liff @yayayayaka) https://github.com/NixOS/nixpkgs/pull/538064
  - [x] backport #538127
- [x] obsidian (@ConradMearns @zaninime @kashw2 @w-lfchen @Prince213) https://github.com/NixOS/nixpkgs/pull/538084
  - [x] backport https://github.com/NixOS/nixpkgs/pull/538232
- [x] picgo (@qrzbing) https://github.com/NixOS/nixpkgs/pull/539811
  - [x] backport  #542868
- [x] pocket-casts (@yayayayaka) #538132
  - [x] backport #538137
- [x] shogihome (@kachick) #537878
  - [x] backport #538157
- [x] vesktop (@getchoo @Scrumplex @vgskye @pluiedev) #542528
  - [x] backport #543023
- [x] vrcx (@ShyAssassin @ImSapphire) https://github.com/NixOS/nixpkgs/pull/537903
  - [x] backport #538235
- [ ] winboat (@Rexcrazy804 @ppom0)
  - [ ] backport

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537847
