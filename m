From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flarum: rename to flarum_1
Date: Tue, 13 Oct 2026 09:28:11 +0000
Message-ID: <573541.patch.cbab75cd5edb@nixpkgs.nixlore.dev>
In-Reply-To: <573541@nixpkgs.nixlore.dev>
References: <573541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573541/commits/cbab75cd5edb09b7d4bb52ab656944b2ae93afc0
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |    6 +
 nixos/modules/services/web-apps/flarum.nix    |   19 +-
 nixos/tests/all-tests.nix                     |    9 +-
 nixos/tests/flarum.nix                        |    5 +-
 pkgs/by-name/fl/flarum/composer.lock          | 9483 -----------------
 pkgs/by-name/fl/flarum/package.nix            |   36 -
 pkgs/by-name/fl/flarum_1/composer.lock        | 9483 +++++++++++++++++
 pkgs/by-name/fl/flarum_1/package.nix          |   38 +
 pkgs/top-level/aliases.nix                    |    1 +
 9 files changed, 9557 insertions(+), 9523 deletions(-)
 delete mode 100644 pkgs/by-name/fl/flarum/composer.lock
 delete mode 100644 pkgs/by-name/fl/flarum/package.nix
 create mode 100644 pkgs/by-name/fl/flarum_1/composer.lock
 create mode 100644 pkgs/by-name/fl/flarum_1/package.nix

[nixlore: this patch is 725389 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/flarum.nix b/nixos/tests/flarum.nix
diff --git a/pkgs/by-name/fl/flarum/composer.lock b/pkgs/by-name/fl/flarum/composer.lock
diff --git a/pkgs/by-name/fl/flarum/package.nix b/pkgs/by-name/fl/flarum/package.nix
diff --git a/pkgs/by-name/fl/flarum_1/composer.lock b/pkgs/by-name/fl/flarum_1/composer.lock
diff --git a/pkgs/by-name/fl/flarum_1/package.nix b/pkgs/by-name/fl/flarum_1/package.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cbab75cd5edb09b7d4bb52ab656944b2ae93afc0.patch
