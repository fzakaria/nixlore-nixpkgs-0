From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_15/20]_h2o:_2.3.0-rolling-2026-10-30_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-11-01?=
Date: Fri, 06 Nov 2026 08:12:53 +0000
Message-ID: <583911.patch.5507f313b611@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/5507f313b611d6c36dba596330c572dd73a68944
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56d2de9b658eae87d93bba7284b710e55178dc5c)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 6afaa529d4a4..984c3bc97616 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-30";
+  version = "2.3.0-rolling-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "94dd3bedc2cc440ed9da90164138c74a3c0d155a";
-    hash = "sha256-l7IVh02SaytvlWTCM034vHjXPvSEmz1YvoXQQ97nwHg=";
+    rev = "0d22c901981c6adefebf483673eef64da968df3e";
+    hash = "sha256-BPmbkt6C5XGDXDDAbqxF56SWjIjyjGB16S7glTBeQWE=";
   };
 
   outputs = [
