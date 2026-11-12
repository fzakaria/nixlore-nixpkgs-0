From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badness: 0.28.0 -> 0.29.1
Date: Thu, 12 Nov 2026 03:21:11 +0000
Message-ID: <587002.patch.3e05f40d0ddc@nixpkgs.nixlore.dev>
In-Reply-To: <587002@nixpkgs.nixlore.dev>
References: <587002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587002/commits/3e05f40d0ddc6930429f7b96edbb01bab82baf56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badness/package.nix b/pkgs/by-name/ba/badness/package.nix
index 80b228c03339..19b30d044166 100644
--- a/pkgs/by-name/ba/badness/package.nix
+++ b/pkgs/by-name/ba/badness/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "badness";
-  version = "0.28.0";
+  version = "0.29.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "badness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G7g1KKW4sonOUtyEVES7NAXPwn3qXhh1JRocJmcXcto=";
+    hash = "sha256-2+J7Uj8nlZab8Ha7BTmkMMkfKcZ+L+luO8U5fU5yfJ8=";
   };
 
-  cargoHash = "sha256-j+0s1PFR82nKn5PLM35NmzBnvEx6pYdtW63RzKNRikE=";
+  cargoHash = "sha256-4ATtbz4dvyueL1wm2WK5ikdz0zZB32USmafc89uketY=";
 
   nativeBuildInputs = [
     installShellFiles
