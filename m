From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uchmviewer: 8.4 -> 8.5
Date: Fri, 26 Dec 2025 14:46:18 +0000
Message-ID: <474353.patch.932e4e7e29ad@nixpkgs.nixlore.dev>
In-Reply-To: <474353@nixpkgs.nixlore.dev>
References: <474353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474353/commits/932e4e7e29ad585eec5349c5676618939f0d97fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uchmviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
index 30996a7a63aa..c7c66cae80a7 100644
--- a/pkgs/by-name/uc/uchmviewer/package.nix
+++ b/pkgs/by-name/uc/uchmviewer/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uchmviewer";
-  version = "8.4";
+  version = "8.5";
 
   src = fetchFromGitHub {
     owner = "eBookProjects";
     repo = "uChmViewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p3KIIg2B+sSlwJr1rNMP7JByxYXyYFsj+UyUiDbJge8=";
+    hash = "sha256-SHPX6fndfeOTyYsIaqXgmDqKkoNowDbqiCHuRsvUZyk=";
   };
 
   nativeBuildInputs = [
