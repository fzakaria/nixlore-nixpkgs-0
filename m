From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libudev-garden: 0.2.1 -> 0.2.2
Date: Wed, 19 Aug 2026 21:59:00 +0000
Message-ID: <554483.patch.9277853db13b@nixpkgs.nixlore.dev>
In-Reply-To: <554483@nixpkgs.nixlore.dev>
References: <554483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554483/commits/9277853db13b0e2a30a0934367713f327eb3a7dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libudev-garden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libudev-garden/package.nix b/pkgs/by-name/li/libudev-garden/package.nix
index a46695d9bc6b..8235c3e79af6 100644
--- a/pkgs/by-name/li/libudev-garden/package.nix
+++ b/pkgs/by-name/li/libudev-garden/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libudev-garden";
-  version = "0.2.1";
+  version = "0.2.2";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Gardenhouse";
     repo = "libudev-garden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+95+3Hb6lkIhpNZF0pQdM9y5GxZCplp/o2nemZJb5Wc=";
+    hash = "sha256-hPNWoVggf1GV/2g2NRyCx36nB9bOkOBNNGl17BF40hY=";
   };
 
   strictDeps = true;
