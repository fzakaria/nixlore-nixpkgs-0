From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raygui: 4.0 -> 5.0
Date: Tue, 21 Jul 2026 02:47:32 +0000
Message-ID: <544053.patch.7ecbcbd0db90@nixpkgs.nixlore.dev>
In-Reply-To: <544053@nixpkgs.nixlore.dev>
References: <544053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544053/commits/7ecbcbd0db909a8ff5c908f9ebf581f30b34e9c4
X-GitHub-Login: r-ryantm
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
