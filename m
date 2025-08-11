From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-camo: 2.6.3 -> 2.6.4
Date: Mon, 11 Aug 2025 14:18:35 +0000
Message-ID: <432819.patch.7f8e5b9fee37@nixpkgs.nixlore.dev>
In-Reply-To: <432819@nixpkgs.nixlore.dev>
References: <432819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432819/commits/7f8e5b9fee37a58c12c19f8de5595ddf3d222774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cactus/go-camo/compare/v2.6.3...v2.6.4

Changelog: https://github.com/cactus/go-camo/releases/tag/v2.6.4
---
 pkgs/by-name/go/go-camo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index 6ae59c258fa1..22103521ed83 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -9,16 +9,16 @@
 
 buildGo124Module rec {
   pname = "go-camo";
-  version = "2.6.3";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "cactus";
     repo = "go-camo";
-    rev = "v${version}";
-    hash = "sha256-uf/r+QDukuFbbsFQal0mfZaGHZYk1fGn8Kt1ipFD/vI=";
+    tag = "v${version}";
+    hash = "sha256-BdKIfDDN6GXc53SFDkJ8Dui5rrm27blA+EEOS/oAanE=";
   };
 
-  vendorHash = "sha256-PQ9Q+xaziTASH361qeBW0mVDtcXwU3/Sm/V/O4T2AP8=";
+  vendorHash = "sha256-0DkIbD+9gIbARqvmudRavwcWVLADGKwEYMMX6a5Qoq4=";
 
   nativeBuildInputs = [
     installShellFiles
