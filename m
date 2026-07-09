From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/7]_picolibc:_1.8.11_=E2=86=92_1.8.12?=
Date: Thu, 09 Jul 2026 12:27:49 +0000
Message-ID: <539970.patch.294eb97a9df1@nixpkgs.nixlore.dev>
In-Reply-To: <539970@nixpkgs.nixlore.dev>
References: <539970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539970/commits/294eb97a9df10d0aefcf59dba74586286f2cd987
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index e6df6ad0fb4c..61dc6fe8c136 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -18,7 +18,7 @@ let
 in
 stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "picolibc";
-  version = "1.8.11";
+  version = "1.8.12";
   strictDeps = true;
 
   outputs = [
@@ -30,7 +30,7 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     owner = "picolibc";
     repo = "picolibc";
     tag = finalAttrs.version;
-    hash = "sha256-9xFkUZJJ2ikyi4/m5B+oDa5Zznm/1aPa8El2JLEZBE8=";
+    hash = "sha256-a2XLUN2U49Lpsyizzb2cQpMbww0cmOUUKdgIj6OHhpQ=";
   };
 
   depsBuildBuild = lib.optionals canExecute [
