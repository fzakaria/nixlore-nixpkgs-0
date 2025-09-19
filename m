From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: mark packages broken
Date: Fri, 19 Sep 2025 19:20:48 +0000
Message-ID: <444422.patch.f9c44c5aab42@nixpkgs.nixlore.dev>
In-Reply-To: <444422@nixpkgs.nixlore.dev>
References: <444422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444422/commits/f9c44c5aab4262a483e96c3e9a7cb5ed88717a06
X-GitHub-Login: wolfgangwalther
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/f9c44c5aab4262a483e96c3e9a7cb5ed88717a06.patch
