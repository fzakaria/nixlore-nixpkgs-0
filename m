From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ranger: update homepage
Date: Sat, 29 Nov 2025 11:30:59 +0000
Message-ID: <466236.patch.6ebdf50b87af@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236/commits/6ebdf50b87af7350878d8560683d8d2be5e7bfa1
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved on Nov 3 to a Codeberg Pages instance
---
 pkgs/by-name/ra/ranger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index c1bb5db49936..e25575151d41 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -71,7 +71,7 @@ python3Packages.buildPythonApplication {
 
   meta = {
     description = "File manager with minimalistic curses interface";
-    homepage = "https://ranger.github.io/";
+    homepage = "https://ranger.fm/";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
