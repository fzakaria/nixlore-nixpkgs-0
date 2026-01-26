From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 37 EOL
Date: Mon, 26 Jan 2026 11:43:54 +0000
Message-ID: <483957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483957
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In about 7 days, we want to remove the source-built electron 37 packaging, and mark the binary version as insecure.
(PR: https://github.com/NixOS/nixpkgs/pull/485007)
The following packages are still referencing it:

- [ ] whalebird (@Weathercold ): -
  - [ ] backport: -
- [x] httptoolkit (@TomaSajt ): https://github.com/NixOS/nixpkgs/pull/484069
  - [ ] backport: https://github.com/NixOS/nixpkgs/pull/501914
- [x] bitwarden-desktop (@amarshall ): https://github.com/NixOS/nixpkgs/pull/484274
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/501908
- [x] heroic (@TomaSajt @keenanweaver @DieracDelta ): https://github.com/NixOS/nixpkgs/pull/484137
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/485082
- [x] joplin-desktop (@fugidev ): https://github.com/NixOS/nixpkgs/pull/480462
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/484066
- [x] super-productivity (@offlinehacker @pineapplehunter @tebriel ): https://github.com/NixOS/nixpkgs/pull/486574
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/491247
- [x] penpot-desktop (@ntbbloodbath ): https://github.com/NixOS/nixpkgs/pull/485182
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/485725
- [x] lx-music-desktop (@StarryReverie ): https://github.com/NixOS/nixpkgs/pull/484701
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/485006
- [x] teams-for-linux (@muscaln @qjoly @chvp @khaneliman @HarisDotParis ): https://github.com/NixOS/nixpkgs/pull/483994
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/484271
- [x] mattermost-desktop (@jokogr @liff ): https://github.com/NixOS/nixpkgs/pull/476180
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/486008
- [x] electron-fiddle (still uses electron_36) (@TomaSajt @andersk ): https://github.com/NixOS/nixpkgs/pull/484260
  - [x] backport: https://github.com/NixOS/nixpkgs/pull/485641

Prior work: #442413 #442413

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483957
