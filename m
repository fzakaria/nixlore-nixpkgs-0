From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] librep: fix homepage
Date: Sat, 26 Sep 2026 10:25:13 +0000
Message-ID: <567137.patch.1ebddac3521a@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/1ebddac3521a8596a102c375f7d8df13a88ccff4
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
