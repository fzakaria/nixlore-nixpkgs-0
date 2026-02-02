From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluefish: 2.2.19 -> 2.4.2
Date: Mon, 02 Feb 2026 01:36:01 +0000
Message-ID: <486119.patch.0e0dab2990bb@nixpkgs.nixlore.dev>
In-Reply-To: <486119@nixpkgs.nixlore.dev>
References: <486119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486119/commits/0e0dab2990bb00e1717886cfb7388033d4fd0a80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluefish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluefish/package.nix b/pkgs/by-name/bl/bluefish/package.nix
index 36d7dc0a02d4..0f5a20392a1d 100644
--- a/pkgs/by-name/bl/bluefish/package.nix
+++ b/pkgs/by-name/bl/bluefish/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluefish";
-  version = "2.2.19";
+  version = "2.4.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/bluefish/bluefish-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-tXTHwSiX3c73Pxmfr6H5i/w2asdvCr5/l6emLIB/kq4=";
+    hash = "sha256-smQfn/gDNxngLFGcXdtL2tvX/3PvJS6Sh9USxHcDd8U=";
   };
 
   nativeBuildInputs = [
