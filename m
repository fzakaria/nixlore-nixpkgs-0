From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] chicken: Run egg tests in checkPhase
Date: Mon, 12 Oct 2026 11:08:42 +0000
Message-ID: <573155.patch.5aff311cf4b4@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/5aff311cf4b4ea477fff6d55cc09b0ce9e02b7dc
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/chicken/5/deps.toml | 753 +++++++++++++++++-
 .../compilers/chicken/5/overrides.nix         | 127 ++-
 .../development/compilers/chicken/6/deps.toml | 453 ++++++++++-
 .../compilers/chicken/6/overrides.nix         | 129 ++-
 .../compilers/chicken/common/default.nix      |   6 +-
 .../chicken/common/eggDerivation.nix          |  82 +-
 .../compilers/chicken/common/read-egg.scm     |  30 +-
 7 files changed, 1461 insertions(+), 119 deletions(-)

[nixlore: this patch is 295076 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/chicken/5/deps.toml b/pkgs/development/compilers/chicken/5/deps.toml
diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
diff --git a/pkgs/development/compilers/chicken/6/deps.toml b/pkgs/development/compilers/chicken/6/deps.toml
diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
diff --git a/pkgs/development/compilers/chicken/common/read-egg.scm b/pkgs/development/compilers/chicken/common/read-egg.scm

The whole patch: https://github.com/NixOS/nixpkgs/commit/5aff311cf4b4ea477fff6d55cc09b0ce9e02b7dc.patch
