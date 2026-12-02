From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsclite: 2.5.3 -> 2.5.4
Date: Wed, 02 Dec 2026 12:09:16 +0000
Message-ID: <596578.patch.0216ffcfed1c@nixpkgs.nixlore.dev>
In-Reply-To: <596578@nixpkgs.nixlore.dev>
References: <596578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596578/commits/0216ffcfed1ca8cc9d66bd1bd538a73452814884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsclite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index c82bd4d3d8ac..ef25e41e42d8 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "2.5.3";
+  version = "2.5.4";
 
   outputs = [
     "out"
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rousseau";
     repo = "PCSC";
     tag = finalAttrs.version;
-    hash = "sha256-+1NtseRHYJmNoth1WhiamKsBjbytTKsUB7/U4g6KkGI=";
+    hash = "sha256-nplGXpm8VFcoY58Ciqd1QFiM0R1JKp4dW/7QbZYBcVY=";
   };
 
   mesonFlags = [
