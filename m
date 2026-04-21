From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] abcde: switch to replace-fail
Date: Tue, 21 Apr 2026 16:35:18 +0000
Message-ID: <512135.patch.ee21e5447b12@nixpkgs.nixlore.dev>
In-Reply-To: <512135@nixpkgs.nixlore.dev>
References: <512135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512135/commits/ee21e5447b12d80336f4933bcc7eaef849f74fa7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abcde/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abcde/package.nix b/pkgs/by-name/ab/abcde/package.nix
index 1b64dcbb07e7..1dd5907bb332 100644
--- a/pkgs/by-name/ab/abcde/package.nix
+++ b/pkgs/by-name/ab/abcde/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     echo CDROMREADERSYNTAX=cdparanoia >>abcde.conf
 
     substituteInPlace "abcde" \
-      --replace "/etc/abcde.conf" "$out/etc/abcde.conf"
+      --replace-fail "/etc/abcde.conf" "$out/etc/abcde.conf"
 
     runHook postConfigure
   '';
