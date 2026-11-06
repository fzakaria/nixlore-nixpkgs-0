From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/20]_h2o:_2.3.0-rolling-2026-10-20_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-21?=
Date: Fri, 06 Nov 2026 08:12:46 +0000
Message-ID: <583911.patch.35cef40e1391@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/35cef40e13914df698c11be66c52579691bf3e8f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41f5e3a5771068b5e95f366b577ffa1e5951331d)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index d3219a47d086..a3d5b54d8579 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-20";
+  version = "2.3.0-rolling-2026-10-21";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "7a5ede4baec1bb7f2c6bf4efdcb3eebd1bc2aaa7";
-    hash = "sha256-VMLbvNxVjlfbV4DURSwfAtT6pJ6NCIeAMtOvo8VCrDk=";
+    rev = "cee2cca61640b50ba67cbdf8ada930d436cc86cc";
+    hash = "sha256-6lRKcvB0WsZX30t/bjpG97g1u4GsbJ37RwTEbgAl6Cc=";
   };
 
   outputs = [
