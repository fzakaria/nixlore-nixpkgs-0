From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppad: 20250000.3 -> 20260000.0
Date: Sun, 04 Jan 2026 16:05:45 +0000
Message-ID: <476887.patch.b5b1c3b6a8d8@nixpkgs.nixlore.dev>
In-Reply-To: <476887@nixpkgs.nixlore.dev>
References: <476887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476887/commits/b5b1c3b6a8d80b2c440189ddd919e9cb51fee432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cppad/package.nix b/pkgs/by-name/cp/cppad/package.nix
index f95fe75ac763..fdd423625a3c 100644
--- a/pkgs/by-name/cp/cppad/package.nix
+++ b/pkgs/by-name/cp/cppad/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cppad";
-  version = "20250000.3";
+  version = "20260000.0";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "CppAD";
     tag = finalAttrs.version;
-    hash = "sha256-nxndrOAgmEbMSVLz66E3X/r35NSgiOvNJnF9BY/IOd0=";
+    hash = "sha256-P8FUcW0AjMTqG7TVtdM6/v+ctyNQXJsImC26bpxz/i8=";
   };
 
   nativeBuildInputs = [
