From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_h2o:_2.3.0-rolling-2026-06-17_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-06-22?=
Date: Tue, 16 Jun 2026 10:14:18 +0000
Message-ID: <532274.patch.d877c0222ea9@nixpkgs.nixlore.dev>
In-Reply-To: <532274@nixpkgs.nixlore.dev>
References: <532274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532274/commits/d877c0222ea94cee154e8f6d97e90ae4e1039809
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 623f6f9d3d55..85bc288af43e 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-06-17";
+  version = "2.3.0-rolling-2026-06-22";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "e42097ed965e2e7d59dcca61e881a80c159e66f2";
-    hash = "sha256-C5NdwFDOk6AZiMWpwBKdEdUmLJAOBzZ4pM5XuVCaiWk=";
+    rev = "f12fb3cca02ba31e89c87bc90041fe800dbed3f2";
+    hash = "sha256-OJ/MF6A6lcxWKgcOntCVc0fkcnQ9FJx8Wn2Pewz0h84=";
   };
 
   outputs = [
