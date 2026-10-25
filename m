From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: 0.23.8 -> 0.24.2
Date: Sun, 25 Oct 2026 20:30:15 +0000
Message-ID: <578971.patch.162ca9034ef0@nixpkgs.nixlore.dev>
In-Reply-To: <578971@nixpkgs.nixlore.dev>
References: <578971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578971/commits/162ca9034ef0d239f507b5460eb0aa40ef12c48e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/introlab/rtabmap/compare/0.23.8...0.24.2

Changelog: https://github.com/introlab/rtabmap/releases/tag/0.24.2
---
 pkgs/by-name/rt/rtabmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 53c7095e9208..bf9becb6e105 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -41,7 +41,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
-  version = "0.23.8";
+  version = "0.24.2";
 
   outputs = [
     "out"
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "introlab";
     repo = "rtabmap";
     tag = finalAttrs.version;
-    hash = "sha256-bVy/C6ZQdY7LmMW3vxxM5PCEtY/hBqrNsIdGcEulagU=";
+    hash = "sha256-ZpW3Dyr0CRsSpX+uW0HPFeh6DNKfkWvaDgzvqa+13iY=";
   };
 
   postPatch =
