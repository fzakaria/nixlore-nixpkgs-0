From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] ks: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:41 +0000
Message-ID: <498095.patch.a3942f3cd29b@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/a3942f3cd29be57e331942ed3d24935885dc8860
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ks/ks/package.nix b/pkgs/by-name/ks/ks/package.nix
index 73fe7a1b8d7e..87cc404537c4 100644
--- a/pkgs/by-name/ks/ks/package.nix
+++ b/pkgs/by-name/ks/ks/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ${finalAttrs.pname} $out/bin/
+    cp ks $out/bin/
 
     runHook postInstall
   '';
