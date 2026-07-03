From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-casts: Bump electron version to 42
Date: Fri, 03 Jul 2026 14:51:11 +0000
Message-ID: <538137.patch.487762020e65@nixpkgs.nixlore.dev>
In-Reply-To: <538137@nixpkgs.nixlore.dev>
References: <538137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538137/commits/487762020e6555d6e5df87db6c835f30a833626b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream already pinned Electron to 42 in their `package.json` for
v0.13.0.

(cherry picked from commit 8bb07fcc0f6c720004c133dbc1d5844fe7565db6)
---
 pkgs/by-name/po/pocket-casts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index 4c598c7e666e..627316ee99ab 100644
--- a/pkgs/by-name/po/pocket-casts/package.nix
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -5,10 +5,10 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
-  electron_40,
+  electron_42,
 }:
 let
-  electron = electron_40;
+  electron = electron_42;
 in
 buildNpmPackage rec {
   pname = "pocket-casts";
