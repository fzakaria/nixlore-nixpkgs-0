From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasmavantage: 0.30 -> 0.31
Date: Tue, 16 Jun 2026 06:35:18 +0000
Message-ID: <532204.patch.526b6b177011@nixpkgs.nixlore.dev>
In-Reply-To: <532204@nixpkgs.nixlore.dev>
References: <532204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532204/commits/526b6b177011d040f11053132d96aaefb2fbe16e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasmavantage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasmavantage/package.nix b/pkgs/by-name/pl/plasmavantage/package.nix
index dfc6c10b34c3..aaf2a023991d 100644
--- a/pkgs/by-name/pl/plasmavantage/package.nix
+++ b/pkgs/by-name/pl/plasmavantage/package.nix
@@ -6,12 +6,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plasmavantage";
-  version = "0.30";
+  version = "0.31";
   src = fetchFromGitLab {
     owner = "Scias";
     repo = "plasmavantage";
     tag = finalAttrs.version;
-    hash = "sha256-++WewCzTWGrMTXhBQQ339W/bDgKO040xeBNhozljsko=";
+    hash = "sha256-SUsPb7NblnTpcju1d1km5877IPnaykiKd1bHJ/D6wyw=";
   };
 
   strictDeps = true;
