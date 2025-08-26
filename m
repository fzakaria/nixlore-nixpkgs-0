From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_h2o:_2.3.0-rolling-2025-08-29_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-09-04?=
Date: Tue, 26 Aug 2025 07:06:55 +0000
Message-ID: <437033.patch.71f34619b97f@nixpkgs.nixlore.dev>
In-Reply-To: <437033@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033/commits/71f34619b97fa1e53b1d9239940658c07d56b2f1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index acfa9a00c053..0c16095ede29 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-08-29";
+  version = "2.3.0-rolling-2025-09-04";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "bf5a9b6aceffb92082009a2e889e420de0ed2b3d";
-    hash = "sha256-0FAmqC4ytsA7/LOAbkLjMPHDxVXfznqEeROHgzqNNh0=";
+    rev = "295033e0b0daa5b481530f00c49759d50f0346a3";
+    hash = "sha256-7yhkLKvGXSc0S3ekC//zo7MZi+MILUp/nPSbKmoTIKQ=";
   };
 
   outputs = [
