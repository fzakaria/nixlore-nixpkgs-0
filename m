From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsoap: 2.8.147 -> 2.8.148
Date: Fri, 11 Dec 2026 04:59:10 +0000
Message-ID: <600625.patch.9c593c4346e9@nixpkgs.nixlore.dev>
In-Reply-To: <600625@nixpkgs.nixlore.dev>
References: <600625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600625/commits/9c593c4346e96f10a3dd79e866b30fffe6ebfdcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index b30a0b5dfe29..5daa5d91c261 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsoap";
-  version = "2.8.147";
+  version = "2.8.148";
 
   src = fetchurl {
     url = "mirror://sourceforge/gsoap2/gsoap_${finalAttrs.version}.zip";
-    hash = "sha256-ES6SpA5zRWb1f3grYeObTrvpBJ8PHK5JiTJy9Z3QluI=";
+    hash = "sha256-w+H/Q9+R8tORVwb6bXVgEwENhUp1HcgPf5FxnuHkdSY=";
   };
 
   buildInputs = [
