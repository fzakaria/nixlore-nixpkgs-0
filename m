From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 38 EOL
Date: Fri, 13 Mar 2026 07:24:19 +0000
Message-ID: <499490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499490
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In about 7 days, we want to remove the source-built electron 38 packaging, and mark the binary version as insecure. The following packages are still referencing it:

- [ ] cherry-studio (@xiaoxiangmoe) #500731
  - [ ] backport
- [x] ente-desktop (@pinpox, @yuyuyureka ) #499911
  - [x] backport #501583
- [x] breitbandmessung (@B4dM4n ) #501552
  - [x] backport #501594
- [x] mattermost-desktop (@jokogr , @liff ) #496878
  - [x] backport #499530
- [ ] rstudio (@ciil, @TomaSajt )
  - [ ] backport
- [x] picgo (@qrzbing ) #499496
  - [x] ~~backport~~ package not yet in 25.11
- [x] pocket-casts  (@yayayayaka ) #501994
  - [ ] backport #502513
- [ ] stoat-desktop (@v3rm1n0 , @RossSmyth )
  - [ ] backport

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499490
