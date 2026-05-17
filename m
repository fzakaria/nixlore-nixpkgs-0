From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 39 EOL
Date: Sun, 17 May 2026 17:12:59 +0000
Message-ID: <521305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521305
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In about 7 days, we want to remove the source-built electron 39 packaging, and mark the binary version as insecure. The following packages are still referencing it:

- [ ] bitwarden-desktop (@amarshall)
  - [ ] backport
- [x] feishin (@BatteredBunny @onny @jlbribeiro) https://github.com/NixOS/nixpkgs/pull/522301
  - [x] backport https://github.com/NixOS/nixpkgs/pull/522742
- [x] httptoolkit (@TomaSajt) https://github.com/NixOS/nixpkgs/pull/521330
  - [ ] backport https://github.com/NixOS/nixpkgs/pull/523592
- [x] koodo-reader (@TomaSajt) https://github.com/NixOS/nixpkgs/pull/521362
  - [ ] backport https://github.com/NixOS/nixpkgs/pull/523593
- [ ] logseq (@TomaSajt) (maintainer note: needs upstream fix)
  - [ ] backport
- [x] netron (@flokli) https://github.com/NixOS/nixpkgs/pull/522149
  - [x] backport https://github.com/NixOS/nixpkgs/pull/523324
- [x] obsidian (@ConradMearns @zaninime @kashw2 @w-lfchen @Prince213) https://github.com/NixOS/nixpkgs/pull/521495
  - [x] backport https://github.com/NixOS/nixpkgs/pull/521527
- [x] openscreen (@Renna42) https://github.com/NixOS/nixpkgs/pull/520316
  - [x] ~~backport~~ not packaged for 25.11
- [x] penpot-desktop (@ntbbloodbath) #524666
  - [x] backport #525161
- [x] rstudio (@ciil, @TomaSajt ) https://github.com/NixOS/nixpkgs/pull/521321
  - [ ] backport (not planned)
- [ ] shiru (@naomieow)
  - [ ] backport
- [ ] splayer (@ccicnce113424)
  - [ ] backport
- [x] vrcx (@ShyAssassin @ImSapphire) https://github.com/NixOS/nixpkgs/pull/518196
  - [x] backport https://github.com/NixOS/nixpkgs/pull/523191
- [ ] zulip (@andersk)
  - [ ] backport

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521305
