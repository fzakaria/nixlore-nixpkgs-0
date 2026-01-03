From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n64recomp: 0-unstable-2025-12-11 -> 0-unstable-2025-12-31
Date: Sat, 03 Jan 2026 01:18:40 +0000
Message-ID: <476457.patch.ff0ad8e0b842@nixpkgs.nixlore.dev>
In-Reply-To: <476457@nixpkgs.nixlore.dev>
References: <476457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476457/commits/ff0ad8e0b8429c50b0ea81a7168e2a1446e70f66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n6/n64recomp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
index f0bc6f344e03..c39f3a88da23 100644
--- a/pkgs/by-name/n6/n64recomp/package.nix
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n64recomp";
-  version = "0-unstable-2025-12-11";
+  version = "0-unstable-2025-12-31";
 
   src = fetchFromGitHub {
     owner = "N64Recomp";
     repo = "N64Recomp";
-    rev = "98bf104b1b5ed83126af8bcab0cc964782617dbf";
-    hash = "sha256-qDV52g04tOCQW+Nqzm8pnXwqs4q027TnHyuGYsGzIhU=";
+    rev = "2b6f05688de2abc7d86da5b4a89b84c2c6acbabe";
+    hash = "sha256-nf1O4Q6ewNbXG4EuFlY+ckP8335ZAUgpH/ckaB9aEZg=";
     fetchSubmodules = true;
   };
 
