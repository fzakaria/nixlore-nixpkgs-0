From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallabag: 2.6.14 -> 2.6.19
Date: Wed, 28 Oct 2026 12:36:03 +0000
Message-ID: <580035.patch.0e107b98b08b@nixpkgs.nixlore.dev>
In-Reply-To: <580035@nixpkgs.nixlore.dev>
References: <580035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580035/commits/0e107b98b08b4495b2ed67d6f27e7b841f462ebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallabag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wallabag/package.nix b/pkgs/by-name/wa/wallabag/package.nix
index 9ddfeb253cf9..18e5c62a00b6 100644
--- a/pkgs/by-name/wa/wallabag/package.nix
+++ b/pkgs/by-name/wa/wallabag/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wallabag";
-  version = "2.6.14";
+  version = "2.6.19";
 
   # Release tarball includes vendored files
   src = fetchurl {
     url = "https://github.com/wallabag/wallabag/releases/download/${finalAttrs.version}/wallabag-${finalAttrs.version}.tar.gz";
-    hash = "sha256-AEk0WuxZfazo4r4shcK453RCF/4V/VMDvKs4EXGe/w0=";
+    hash = "sha256-Q4bLapmYUQYcrTIGdfGaodUae7RN4qwSA/MEdKF8l14=";
   };
 
   patches = [
