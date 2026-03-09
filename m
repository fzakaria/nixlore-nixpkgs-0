From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] karakeep: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:38 +0000
Message-ID: <498095.patch.3a786c90d228@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/3a786c90d228547eaa6ca341e3e058a29935af33
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index c4c19194f9ef..bb4e6841d7a3 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # We need to pass the patched source code, so pnpm sees the patched version
     src = stdenv.mkDerivation {
-      name = "${finalAttrs.pname}-patched-source";
+      name = "karakeep-patched-source";
       inherit (finalAttrs) src patches;
       installPhase = ''
         cp -pr --reflink=auto -- . $out
