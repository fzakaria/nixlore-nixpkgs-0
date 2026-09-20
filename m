From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] librep: fix homepage
Date: Sun, 20 Sep 2026 03:08:46 +0000
Message-ID: <565116.patch.7b48adaba180@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/7b48adaba180c925841220b4ed05b910b14ad7bb
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librep/package.nix b/pkgs/by-name/li/librep/package.nix
index df4f05cb0d90..ba063e8acdd5 100644
--- a/pkgs/by-name/li/librep/package.nix
+++ b/pkgs/by-name/li/librep/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
 
   meta = {
-    homepage = "http://sawfish.tuxfamily.org/";
+    homepage = "https://github.com/SawfishWM/librep";
     description = "Fast, lightweight, and versatile Lisp environment";
     longDescription = ''
       librep is a Lisp system for UNIX, comprising an interpreter, a byte-code
