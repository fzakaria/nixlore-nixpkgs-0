From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_14/20]_h2o:_2.3.0-rolling-2026-10-29_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-30?=
Date: Fri, 06 Nov 2026 08:12:52 +0000
Message-ID: <583911.patch.2ad92e5c5447@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/2ad92e5c544771d8a93dcd899d0ec1cb9271d999
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6dbea5f303c01ebf8070028e747000d376d43103)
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
