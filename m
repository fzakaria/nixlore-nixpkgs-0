From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: taffybar
Date: Sun, 28 Sep 2025 10:45:04 +0000
Message-ID: <446879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446879
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Stackage LTS 24 now includes GTK 4 compatible packages, dependencies of taffybar [have started to fail to build](https://hydra.nixos.org/build/307611431).

Affected packages:

- [ ] gtk-strut
- [x] gi-gtk-hs

See also:

- https://github.com/taffybar/taffybar/issues/606
- https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3315264888

cc @rvl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446879
