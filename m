From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raygui: 4.0 -> 5.0
Date: Sat, 03 Oct 2026 14:39:54 +0000
Message-ID: <569860.patch.90f281847255@nixpkgs.nixlore.dev>
In-Reply-To: <569860@nixpkgs.nixlore.dev>
References: <569860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569860/commits/90f281847255544f2870d02af1abaf13efac3888
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raygui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raygui/package.nix b/pkgs/by-name/ra/raygui/package.nix
index f2aefbdef6f3..b1d747aa53cd 100644
--- a/pkgs/by-name/ra/raygui/package.nix
+++ b/pkgs/by-name/ra/raygui/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raygui";
-  version = "4.0";
+  version = "5.0";
 
   src = fetchFromGitHub {
     owner = "raysan5";
     repo = "raygui";
     tag = finalAttrs.version;
-    hash = "sha256-1qnChZYsb0e5LnPhvs6a/R5Ammgj2HWFNe9625sBRo8=";
+    hash = "sha256-jcSfKCKgmDA26cMHXUjI9+SCG+Ui+B8z4C8UUd6paWs=";
   };
 
   dontBuild = true;
