From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluefish: 2.2.17 -> 2.2.19
Date: Sun, 02 Nov 2025 11:22:04 +0000
Message-ID: <457776.patch.7cb06be0b3ee@nixpkgs.nixlore.dev>
In-Reply-To: <457776@nixpkgs.nixlore.dev>
References: <457776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457776/commits/7cb06be0b3ee04c3f77edf9122d78710e9fa969c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluefish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluefish/package.nix b/pkgs/by-name/bl/bluefish/package.nix
index 5fabf05d836e..36d7dc0a02d4 100644
--- a/pkgs/by-name/bl/bluefish/package.nix
+++ b/pkgs/by-name/bl/bluefish/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluefish";
-  version = "2.2.17";
+  version = "2.2.19";
 
   src = fetchurl {
     url = "mirror://sourceforge/bluefish/bluefish-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Onn2Ql4Uk56hNPlsFCTjqsBb7pWQS+Q0WBiDB4p7clM=";
+    hash = "sha256-tXTHwSiX3c73Pxmfr6H5i/w2asdvCr5/l6emLIB/kq4=";
   };
 
   nativeBuildInputs = [
