From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n64recomp: 0-unstable-2025-11-25 -> 0-unstable-2025-12-03
Date: Mon, 08 Dec 2025 08:23:34 +0000
Message-ID: <468905.patch.aef0e3ef07ef@nixpkgs.nixlore.dev>
In-Reply-To: <468905@nixpkgs.nixlore.dev>
References: <468905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468905/commits/aef0e3ef07efa8c8a1b08bbca027df3a6683a235
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n6/n64recomp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
index cc900bf38b97..7e0f215b2862 100644
--- a/pkgs/by-name/n6/n64recomp/package.nix
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n64recomp";
-  version = "0-unstable-2025-11-25";
+  version = "0-unstable-2025-12-03";
 
   src = fetchFromGitHub {
     owner = "N64Recomp";
     repo = "N64Recomp";
-    rev = "0fab168437a564c1fc93786acdaadcd6bb8c52f1";
-    hash = "sha256-Cuw9922HLjiF1viYe1qCtmncEZDHTjIz4acffxNZ/ss=";
+    rev = "07fcdac76da3e47105238d45defe83d56c2821f5";
+    hash = "sha256-KvoJB6M9GX0nm9D4X7P43w8PgHNkGCfj9yuzqc17y8s=";
     fetchSubmodules = true;
   };
 
