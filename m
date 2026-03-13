From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uchmviewer: 8.5 -> 8.6
Date: Fri, 13 Mar 2026 00:28:43 +0000
Message-ID: <499418.patch.0439d4294c3b@nixpkgs.nixlore.dev>
In-Reply-To: <499418@nixpkgs.nixlore.dev>
References: <499418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499418/commits/0439d4294c3b93faad8bb6cf637472732c4a0b17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uchmviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
index c7c66cae80a7..b716a580e937 100644
--- a/pkgs/by-name/uc/uchmviewer/package.nix
+++ b/pkgs/by-name/uc/uchmviewer/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uchmviewer";
-  version = "8.5";
+  version = "8.6";
 
   src = fetchFromGitHub {
     owner = "eBookProjects";
     repo = "uChmViewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SHPX6fndfeOTyYsIaqXgmDqKkoNowDbqiCHuRsvUZyk=";
+    hash = "sha256-y2ya2HjwC/TEdWrJ/o9lMgbWNenXQ2qK0TNkpSgDgls=";
   };
 
   nativeBuildInputs = [
