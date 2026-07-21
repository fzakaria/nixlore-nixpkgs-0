From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/16]_h2o:_2.3.0-rolling-2026-05-25_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-05-28?=
Date: Tue, 21 Jul 2026 14:43:11 +0000
Message-ID: <544241.patch.f1550beea05f@nixpkgs.nixlore.dev>
In-Reply-To: <544241@nixpkgs.nixlore.dev>
References: <544241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544241/commits/f1550beea05ff6ed3ca62b746aaf5c34f9240843
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e22df82761e44df34d3c6f8e18087c1fbcb05b61)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 3214b820177b..dde25bc993f8 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-05-25";
+  version = "2.3.0-rolling-2026-05-28";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "e27c3e6d8cc04b8b7c3dea35dbd00e41d5ad734c";
-    hash = "sha256-9KMAwNR8Ensdom7fijEvtae/hcYmH8wZsk4tDZf01Bw=";
+    rev = "11b0cfa2771e3ccad4a852e72473e4e278ab1de7";
+    hash = "sha256-uqzjq0+SmmdjNIFU0lrQ1JVZJISBdEqo8nTuEGIp7hI=";
   };
 
   outputs = [
