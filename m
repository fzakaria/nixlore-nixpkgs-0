From: "k4smiley" <k4smiley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defaultbrowser: unstable-2020-07-23 -> 1.1-unstable-2024-09-04
Date: Thu, 06 Nov 2025 06:29:46 +0000
Message-ID: <459051.patch.15fdd147c640@nixpkgs.nixlore.dev>
In-Reply-To: <459051@nixpkgs.nixlore.dev>
References: <459051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459051/commits/15fdd147c640ce3217214af9f5a2dc29d214371d
X-GitHub-Login: k4smiley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defaultbrowser/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/defaultbrowser/package.nix b/pkgs/by-name/de/defaultbrowser/package.nix
index 744bc447fdd2..ef284ea0af4d 100644
--- a/pkgs/by-name/de/defaultbrowser/package.nix
+++ b/pkgs/by-name/de/defaultbrowser/package.nix
@@ -3,16 +3,15 @@
   stdenv,
   fetchFromGitHub,
 }:
-
 stdenv.mkDerivation {
   pname = "defaultbrowser";
-  version = "unstable-2020-07-23";
+  version = "1.1-unstable-2024-09-04";
 
   src = fetchFromGitHub {
     owner = "kerma";
     repo = "defaultbrowser";
-    rev = "d2860c00dd7fbb5d615232cc819d7d492a6a6ddb";
-    sha256 = "sha256-SelUQXoKtShcDjq8uKg3wM0kG2opREa2DGQCDd6IsOQ=";
+    rev = "ad812c4e678a1e1f04cc44b8ab6d1ed5b8733359";
+    hash = "sha256-lZgIfbvTxlxlEh/NvNonZ1fVvcFynXWW1Fu2f9FIWiU=";
   };
 
   makeFlags = [
