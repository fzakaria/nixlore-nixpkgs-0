From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n64recomp: 0-unstable-2026-01-17 -> 0-unstable-2026-05-17
Date: Fri, 22 May 2026 02:35:56 +0000
Message-ID: <522893.patch.b1eb11bbd091@nixpkgs.nixlore.dev>
In-Reply-To: <522893@nixpkgs.nixlore.dev>
References: <522893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522893/commits/b1eb11bbd0910408590b38f5906d7cd1f2f06e06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n6/n64recomp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
index 3ddce615c014..73f99962aa96 100644
--- a/pkgs/by-name/n6/n64recomp/package.nix
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n64recomp";
-  version = "0-unstable-2026-01-17";
+  version = "0-unstable-2026-05-17";
 
   src = fetchFromGitHub {
     owner = "N64Recomp";
     repo = "N64Recomp";
-    rev = "81213c1831fab2521a6a5459c67b63437d67e253";
-    hash = "sha256-BfZTmKAXn+9b0lHg0SbTP4/ZTjk7IqvPc78ab8XNFoM=";
+    rev = "70a894aad8d3491ca0fccee1f94dae8190845686";
+    hash = "sha256-4y1Cb2lmVZi+IoIBY9AZuWa+XPoBejdd1rL/uTjM07E=";
     fetchSubmodules = true;
   };
 
