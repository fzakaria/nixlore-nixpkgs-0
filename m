From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_11/20]_h2o:_2.3.0-rolling-2026-10-23_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-24?=
Date: Fri, 06 Nov 2026 08:12:49 +0000
Message-ID: <583911.patch.0117d2a9e7db@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/0117d2a9e7db387443fc3825429a9ab6ea2ae0c2
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e767e92c6d1201955a0086f42bf98d67b18a5e86)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 46746b5c1eeb..5f03076a7560 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-23";
+  version = "2.3.0-rolling-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "6263f6048e7144c96f7b1177d5562627739976bd";
-    hash = "sha256-eNqNQZtWhvDjma+HPuppmL3Jq+pCsVlggQEXyRPT0v8=";
+    rev = "8c95f0682c3ff573c8ab6451ed3587b82eb15a4d";
+    hash = "sha256-snaDwyTY5807X0x7PwH0XcAwDYX7cOsu5SRdB6zibN0=";
   };
 
   outputs = [
