From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] pipelight: fix homepage
Date: Sat, 26 Sep 2026 10:26:37 +0000
Message-ID: <567139.patch.efb752e0b8a1@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/efb752e0b8a180e9a06837f20ecc558fbecbf43e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipelight/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipelight/package.nix b/pkgs/by-name/pi/pipelight/package.nix
index d0b4c77d26e6..09a0b76e0b72 100644
--- a/pkgs/by-name/pi/pipelight/package.nix
+++ b/pkgs/by-name/pi/pipelight/package.nix
@@ -78,7 +78,7 @@ stdenv'.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "http://pipelight.net/";
+    homepage = "https://bitbucket.org/mmueller2012/pipelight";
     license = with lib.licenses; [
       mpl11
       gpl2Only
