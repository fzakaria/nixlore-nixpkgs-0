From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions: update for 2026-09-27
Date: Sun, 27 Sep 2026 15:03:08 +0000
Message-ID: <567532.patch.7d15903f6875@nixpkgs.nixlore.dev>
In-Reply-To: <567532@nixpkgs.nixlore.dev>
References: <567532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567532/commits/7d15903f6875cf9a84e09429c47acaac6ed42b54
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the size of `extensions.json` by ~6M.
---
 .../desktops/gnome/extensions/collisions.json |     5 +
 .../gnome/extensions/extensionOverrides.nix   |     1 -
 .../ding_at_rastersoft.com.patch              |    53 +-
 .../gnome/extensions/extensionRenames.nix     |     4 +
 .../desktops/gnome/extensions/extensions.json | 10883 ++--------------
 5 files changed, 936 insertions(+), 10010 deletions(-)

[nixlore: this patch is 11497885 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/7d15903f6875cf9a84e09429c47acaac6ed42b54.patch
