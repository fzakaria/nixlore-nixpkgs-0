From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_18/20]_h2o:_2.3.0-rolling-2026-11-04_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-11-05?=
Date: Fri, 06 Nov 2026 08:12:56 +0000
Message-ID: <583911.patch.17ceec5b371d@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/17ceec5b371d2f89373814baa0ffff6e783b90dc
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09e2cddbf9cb952ab926bf134d515e64d51db52d)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 2d31df8d2435..bb4d6379915e 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-04";
+  version = "2.3.0-rolling-2026-11-05";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "1b5ef77ebc3a6ec94ce297a87a9c644fa048ba3f";
-    hash = "sha256-z8teg5zzxRyLMjKyb+el76bbI4/paFpsbL0Nd/e1qy8=";
+    rev = "a97e867972e3147ce3d93d5c4c6f6630eb6b5f26";
+    hash = "sha256-j9oL+plahO5+ENH2v+nXABxaqQWYIFUMskqTovevlME=";
   };
 
   outputs = [
