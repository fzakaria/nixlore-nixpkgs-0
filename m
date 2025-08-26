From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/6]_h2o:_2.3.0-rolling-2025-08-22_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-08-26?=
Date: Tue, 26 Aug 2025 07:06:51 +0000
Message-ID: <437033.patch.a1ce2bbbdd64@nixpkgs.nixlore.dev>
In-Reply-To: <437033@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033/commits/a1ce2bbbdd64c3439adb46db01739d190c441889
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 2f4b722984d9..c0972b3e02e5 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-08-22";
+  version = "2.3.0-rolling-2025-08-26";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "6476496bd544c3c7f601d7ab2b07e378e8310e11";
-    hash = "sha256-ZSBYg1HCuYifTyDmHyNIjEWab5N1TT+q/4m62mFFDJ0=";
+    rev = "5be9443086fb39a24538d23175b01348553904fc";
+    hash = "sha256-ckudEKFcZy3ouCF7F6UtW8GaoohYzw7ifjEfxuxRb9Y=";
   };
 
   outputs = [
