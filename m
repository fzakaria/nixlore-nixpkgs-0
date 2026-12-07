From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: drop taglib_1
Date: Mon, 07 Dec 2026 10:43:52 +0000
Message-ID: <598705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598705
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prompted due to #598476 i became aware of our `taglib_1` package.

The last v1 release was published on 2023-07-01
The first v2 release was published on 2024-01-24

I would say that seems like a long enough grace period and i would consider v1 well past it's EoL.
We should drop it until our next release.

The following packages still reference it:

- [ ] `vlc` @nick-linux8 #598529
- [ ] `chickenPackages_5.chickenEggs.taglib` @corngood @nagy @konst-aa @Xophmeister - [fine to mark broken](https://github.com/NixOS/nixpkgs/issues/598705#issuecomment-7518104636)
- [ ] `ocamlPackages.taglib` @D4ndellion
- [ ] `kdePackages.kasts` @NixOS/qt-kde #598529
- [ ] `animeko` @pokon548
- [ ] `cantata` @peterhoeg
- [x] `clementine` @phanirithvij #593637 (was already done, i seemingly used an old checkout 🙈)
- [ ] `easytag`
- [ ] `loudgain`

Please verify if it is actually still needed and ideally remove that dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598705
