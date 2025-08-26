From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_h2o:_2.3.0-rolling-2025-08-26_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-08-27?=
Date: Tue, 26 Aug 2025 07:06:52 +0000
Message-ID: <437033.patch.d80a207a5e35@nixpkgs.nixlore.dev>
In-Reply-To: <437033@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033/commits/d80a207a5e35207ddd9abce1dcc6f4b4a72bce88
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index c0972b3e02e5..aff619d07f74 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-08-26";
+  version = "2.3.0-rolling-2025-08-27";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "5be9443086fb39a24538d23175b01348553904fc";
-    hash = "sha256-ckudEKFcZy3ouCF7F6UtW8GaoohYzw7ifjEfxuxRb9Y=";
+    rev = "ac9d8dde95f73d384a42e6d378b360ceea47c2c1";
+    hash = "sha256-jateBWAlsJnr9e6pjdS+SWsunyvZ+9c+nFF/QhEo/+I=";
   };
 
   outputs = [
