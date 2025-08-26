From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/6]_h2o:_2.3.0-rolling-2025-08-27_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-08-28?=
Date: Tue, 26 Aug 2025 07:06:53 +0000
Message-ID: <437033.patch.6149f87c6e44@nixpkgs.nixlore.dev>
In-Reply-To: <437033@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033/commits/6149f87c6e4477f971a61b13ee273f0fc29164c0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index aff619d07f74..057b5f90da1f 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-08-27";
+  version = "2.3.0-rolling-2025-08-28";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "ac9d8dde95f73d384a42e6d378b360ceea47c2c1";
-    hash = "sha256-jateBWAlsJnr9e6pjdS+SWsunyvZ+9c+nFF/QhEo/+I=";
+    rev = "42e4a8cedc867cfe08cb0bc4741372214a95c063";
+    hash = "sha256-X3L0Dph2bfDoe5QhPGSMb5abWbnpV8CrL2qS0rYL+Y4=";
   };
 
   outputs = [
