From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_h2o:_2.3.0-rolling-2025-08-28_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-08-29?=
Date: Tue, 26 Aug 2025 07:06:54 +0000
Message-ID: <437033.patch.ebb177f09ded@nixpkgs.nixlore.dev>
In-Reply-To: <437033@nixpkgs.nixlore.dev>
References: <437033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437033/commits/ebb177f09dedd92161d4573ebc2c8d82d84edcb8
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 057b5f90da1f..acfa9a00c053 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-08-28";
+  version = "2.3.0-rolling-2025-08-29";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "42e4a8cedc867cfe08cb0bc4741372214a95c063";
-    hash = "sha256-X3L0Dph2bfDoe5QhPGSMb5abWbnpV8CrL2qS0rYL+Y4=";
+    rev = "bf5a9b6aceffb92082009a2e889e420de0ed2b3d";
+    hash = "sha256-0FAmqC4ytsA7/LOAbkLjMPHDxVXfznqEeROHgzqNNh0=";
   };
 
   outputs = [
