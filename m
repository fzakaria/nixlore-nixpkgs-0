From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppad: 20250000.2 -> 20250000.3
Date: Tue, 09 Dec 2025 14:03:10 +0000
Message-ID: <469299.patch.497b186ebfa4@nixpkgs.nixlore.dev>
In-Reply-To: <469299@nixpkgs.nixlore.dev>
References: <469299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469299/commits/497b186ebfa4f7e702101c63d3e767d0a9df5da3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cppad/package.nix b/pkgs/by-name/cp/cppad/package.nix
index 49f97e0a0f4a..f95fe75ac763 100644
--- a/pkgs/by-name/cp/cppad/package.nix
+++ b/pkgs/by-name/cp/cppad/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cppad";
-  version = "20250000.2";
+  version = "20250000.3";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "CppAD";
     tag = finalAttrs.version;
-    hash = "sha256-rAKD/PAjepDchvrJp7iLYw5doNq8Af1oVh61gfMcNYI=";
+    hash = "sha256-nxndrOAgmEbMSVLz66E3X/r35NSgiOvNJnF9BY/IOd0=";
   };
 
   nativeBuildInputs = [
