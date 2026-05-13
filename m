From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igsc: 0.9.6 -> 1.3.0
Date: Wed, 13 May 2026 00:18:17 +0000
Message-ID: <519590.patch.f69fcb6642b3@nixpkgs.nixlore.dev>
In-Reply-To: <519590@nixpkgs.nixlore.dev>
References: <519590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519590/commits/f69fcb6642b302815490b779c168548df4bfda6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igsc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igsc/package.nix b/pkgs/by-name/ig/igsc/package.nix
index aa5281d62be5..ee77e5944f1f 100644
--- a/pkgs/by-name/ig/igsc/package.nix
+++ b/pkgs/by-name/ig/igsc/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "igsc";
-  version = "0.9.6";
+  version = "1.3.0";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "igsc";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-ecjcDYirbJC2s48+SOwFuJAJQ6eaabTrmgTjgb+dXrA=";
+    hash = "sha256-GdeGGrnkxJQlg+vVQan5rJW/rxlStD4TAmWxfloX0+k=";
   };
 
   buildInputs = [
