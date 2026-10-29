From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_h2o:_2.3.0-rolling-2026-10-29_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-10-30?=
Date: Thu, 29 Oct 2026 02:46:39 +0000
Message-ID: <580353.patch.6dbea5f303c0@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353/commits/6dbea5f303c01ebf8070028e747000d376d43103
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 748ac119b68b..6afaa529d4a4 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-29";
+  version = "2.3.0-rolling-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "3d4e34dd8a66f9d921d12be1c5a8ae4e1532e34a";
-    hash = "sha256-J/cDrQSUjLNGT8Oul0tDB9mynUTHNVPp3CkMxuNq3Lo=";
+    rev = "94dd3bedc2cc440ed9da90164138c74a3c0d155a";
+    hash = "sha256-l7IVh02SaytvlWTCM034vHjXPvSEmz1YvoXQQ97nwHg=";
   };
 
   outputs = [
