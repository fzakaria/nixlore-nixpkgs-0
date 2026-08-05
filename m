From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_h2o:_2.3.0-rolling-2026-07-31_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-08-04?=
Date: Wed, 05 Aug 2026 14:24:28 +0000
Message-ID: <549549.patch.0cae902f57a4@nixpkgs.nixlore.dev>
In-Reply-To: <549549@nixpkgs.nixlore.dev>
References: <549549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549549/commits/0cae902f57a413d8b2cc9ba2bfe4e3d620510ea5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed8b78e9bdc8b186ed04b2916aa90733b979610b)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 7a5f1ccc7612..71973bb498c1 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-07-31";
+  version = "2.3.0-rolling-2026-08-04";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "ba16320ad18c2bb2e28478ce9e37b9a57a5c98f6";
-    hash = "sha256-MmfypvlLJ3NeZ1Nyeyzo1mXxICllQPBwwseOo+rC1Ig=";
+    rev = "706842c0f8c0d9422efb97a4d8ef7d6ec9df87b7";
+    hash = "sha256-VAzD1Ki17TcV4z07rK7ByGRYP6Ikg6aVfny9KvGZKp4=";
   };
 
   outputs = [
