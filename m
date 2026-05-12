From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions: auto-update, add gnome 50
Date: Tue, 12 May 2026 13:35:40 +0000
Message-ID: <519427.patch.da411313ec50@nixpkgs.nixlore.dev>
In-Reply-To: <519427@nixpkgs.nixlore.dev>
References: <519427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519427/commits/da411313ec50e9d71303c5fe0133fba53ea270e7
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   27 +-
 pkgs/desktops/gnome/extensions/default.nix    |    3 +-
 .../gnome/extensions/extensionRenames.nix     |   24 +-
 .../desktops/gnome/extensions/extensions.json | 6148 ++++++++++-------
 .../gnome/extensions/update-extensions.py     |    3 +-
 pkgs/top-level/all-packages.nix               |    1 +
 6 files changed, 3827 insertions(+), 2379 deletions(-)

[nixlore: this patch is 7047046 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/da411313ec50e9d71303c5fe0133fba53ea270e7.patch
