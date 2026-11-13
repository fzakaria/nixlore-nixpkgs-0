From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_h2o:_2.3.0-rolling-2026-11-10_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-11-11?=
Date: Fri, 13 Nov 2026 22:23:10 +0000
Message-ID: <587865.patch.ff99ba213495@nixpkgs.nixlore.dev>
In-Reply-To: <587865@nixpkgs.nixlore.dev>
References: <587865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587865/commits/ff99ba2134950ba464129ea027f41727754a96ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ec0954511ef55529d54795893c950a9d7659777)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 8073cdcdb179..9ae51f8512dd 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-10";
+  version = "2.3.0-rolling-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "c2fc50698d9781b7f27f1996b05ae039722aca0b";
-    hash = "sha256-HENxKNmm8QY5dbC3Q6IzP/Xu4njQOUUfNsniTGB6fpg=";
+    rev = "d19f742b00a4bb71207524f2eed99464854d24cd";
+    hash = "sha256-0aY4egFQrKriSDhe9MUePumngL1vPPv8eS3On2YwTrE=";
   };
 
   outputs = [
