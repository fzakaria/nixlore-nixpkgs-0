From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/93] deezer-enhanced: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:16 +0000
Message-ID: <516961.patch.051465c336f7@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/051465c336f748af28698671868692c11822797c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deezer-enhanced/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index 67de6767442a..ccf1f68576ce 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -92,7 +92,7 @@ stdenvNoCC.mkDerivation rec {
     mv usr/* $out
 
     ### Wrap deezer-enhanced to include all libraries in the environment
-    wrapProgram $out/bin/${pname} \
+    wrapProgram $out/bin/deezer-enhanced \
       --set LD_LIBRARY_PATH ${
         lib.makeLibraryPath [
           ### Xorg libs
