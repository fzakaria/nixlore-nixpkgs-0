From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-09-14 -> 0-unstable-2026-09-22
Date: Fri, 25 Sep 2026 20:56:00 +0000
Message-ID: <566955.patch.fdea38dfc8a4@nixpkgs.nixlore.dev>
In-Reply-To: <566955@nixpkgs.nixlore.dev>
References: <566955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566955/commits/fdea38dfc8a4586520609a296e59f7a5bbe60cff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 7d73c88c21bd..6659a9934c00 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-09-14";
+  version = "0-unstable-2026-09-22";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "6f9840568bb7dc9f5a9adb94801a99b18a7b2a60";
-    hash = "sha256-VDRWBsFt672IVtBUktXVtOWav5G2+SYpkQhtKUhLgR0=";
+    rev = "c9c8e483b13249ba5f0060fc4b36071da6d67261";
+    hash = "sha256-aXRR+U95/LnyY1EG7O69WD4vydFN0me5VBtQqROjGss=";
   };
 
   dontConfigure = true;
