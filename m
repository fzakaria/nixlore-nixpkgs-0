From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock: 2.15 -> 2.16
Date: Sun, 16 Aug 2026 16:50:07 +0000
Message-ID: <553375.patch.e329965a1cf2@nixpkgs.nixlore.dev>
In-Reply-To: <553375@nixpkgs.nixlore.dev>
References: <553375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553375/commits/e329965a1cf20e3ccff488c47c3cf9abb2b48671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3lock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3lock/package.nix b/pkgs/by-name/i3/i3lock/package.nix
index 3e7c8c6a3a14..4503ef311538 100644
--- a/pkgs/by-name/i3/i3lock/package.nix
+++ b/pkgs/by-name/i3/i3lock/package.nix
@@ -25,7 +25,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "i3lock";
-  version = "2.15";
+  version = "2.16";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "i3";
     repo = "i3lock";
     tag = finalAttrs.version;
-    hash = "sha256-OyV6GSLnNV3GUqrfs3OBnIaBvicH2PXgeY4acOk5dR4=";
+    hash = "sha256-keTHSNWEtnMfwUWT6EN0Zq0Yr54R6ywmfmfIPQBzGBs=";
   };
 
   separateDebugInfo = true;
