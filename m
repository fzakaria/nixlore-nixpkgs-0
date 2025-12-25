From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/60] haskellPackages.geojson: jailbreak as deps have already been bumped upstream
Date: Thu, 25 Dec 2025 18:57:26 +0000
Message-ID: <474176.patch.7b8be0413633@nixpkgs.nixlore.dev>
In-Reply-To: <474176@nixpkgs.nixlore.dev>
References: <474176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474176/commits/7b8be04136337080d1c2e76434aa1bdde3e7a43d
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix derivation has too strict bounds on containers, deepseq, and text.
See PR #472728 for more details.
---
 .../configuration-hackage2nix/broken.yaml     |       1 -
 .../haskell-modules/hackage-packages.nix      | 1118393 +++++---------
 2 files changed, 356978 insertions(+), 761416 deletions(-)

[nixlore: this patch is 30819552 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7b8be04136337080d1c2e76434aa1bdde3e7a43d.patch
