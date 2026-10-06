From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/7]_h2o:_2.3.0-rolling-2026-09-10_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-10-06?=
Date: Tue, 06 Oct 2026 18:28:28 +0000
Message-ID: <570963.patch.c0477b9092e5@nixpkgs.nixlore.dev>
In-Reply-To: <570963@nixpkgs.nixlore.dev>
References: <570963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570963/commits/c0477b9092e515cdd48a8323f41c9f330b9a1421
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index ca86e3581053..ae900397fdde 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-09-10";
+  version = "2.3.0-rolling-2026-10-06";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "cac7e6568ad98a848f099ecd0a18b881f632479a";
-    hash = "sha256-ohdJtdxqSeCp4oMbx9LUfEP0sZ2hX+DsNgGz5ZUgq0U=";
+    rev = "5da50541a4b6a038c9cea493f740747cf964f4a8";
+    hash = "sha256-Q88001f+4rllWCab+WSHQ+a8yzS/7bUxf3iw7PFWcGE=";
   };
 
   outputs = [
