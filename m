From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amethyst-mod-manager: 2.6.2 -> 2.6.3
Date: Wed, 18 Nov 2026 11:24:11 +0000
Message-ID: <589889.patch.dbd1685bb641@nixpkgs.nixlore.dev>
In-Reply-To: <589889@nixpkgs.nixlore.dev>
References: <589889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589889/commits/dbd1685bb6417cf153a48c3e314a5dc232ca5591
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 38f6744eef05..d4a6ab38b39d 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -29,13 +29,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "amethyst-mod-manager";
-  version = "2.6.2";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "ChrisDKN";
     repo = "Amethyst-Mod-Manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uF7B/lJIy96d9yKMLP/80FR5LgyX34MnxarMlSvx2Y0=";
+    hash = "sha256-jd99jkUj4aAxsqw9aAnEt1v3h4XKsL8QtmLDeF6bGpg=";
   };
 
   patches = [
