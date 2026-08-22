From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsampler: 1.0.2 -> 1.0.3
Date: Sat, 22 Aug 2026 13:54:01 +0000
Message-ID: <555403.patch.4eecc007b5bf@nixpkgs.nixlore.dev>
In-Reply-To: <555403@nixpkgs.nixlore.dev>
References: <555403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555403/commits/4eecc007b5bf01f9c18c3d9267c19d98a1aa2002
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qs/qsampler/package.nix b/pkgs/by-name/qs/qsampler/package.nix
index 00e2b1bea1e7..e784f137971f 100644
--- a/pkgs/by-name/qs/qsampler/package.nix
+++ b/pkgs/by-name/qs/qsampler/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qsampler";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/qsampler/qsampler-${finalAttrs.version}.tar.gz";
-    hash = "sha256-z+rSHQD/HpEdpGpYqNoMXRUPnmmav5qORcLel43Ahk8=";
+    hash = "sha256-z6TlPsiccyYvr/DqUX+r6mLYHLkctvVD/ihzt8SLRkY=";
   };
 
   nativeBuildInputs = [
