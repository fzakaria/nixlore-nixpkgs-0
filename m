From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] haskellPackages: mark packages broken
Date: Sun, 21 Sep 2025 05:31:16 +0000
Message-ID: <444862.patch.78b49c6a656a@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/78b49c6a656a1b02338cd700c2becd3f344dd1cc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created with mark-broken.sh
---
 .../configuration-hackage2nix/broken.yaml     | 318 ++++++++
 .../transitive-broken.yaml                    | 130 +++
 .../haskell-modules/hackage-packages.nix      | 757 ++++++++++++++++++
 3 files changed, 1205 insertions(+)

[nixlore: this patch is 301788 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/78b49c6a656a1b02338cd700c2becd3f344dd1cc.patch
