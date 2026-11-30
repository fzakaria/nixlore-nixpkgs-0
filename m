From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-objstorage: 8.0.0 -> 9.0.0
Date: Mon, 30 Nov 2026 23:30:47 +0000
Message-ID: <595849.patch.0860e07b04d9@nixpkgs.nixlore.dev>
In-Reply-To: <595849@nixpkgs.nixlore.dev>
References: <595849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595849/commits/0860e07b04d989af273fefd5466ad6ef5ce9d770
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-objstorage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-objstorage/default.nix b/pkgs/development/python-modules/swh-objstorage/default.nix
index fa8c687df650..c3dfed2c6935 100644
--- a/pkgs/development/python-modules/swh-objstorage/default.nix
+++ b/pkgs/development/python-modules/swh-objstorage/default.nix
@@ -54,7 +54,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-objstorage";
-  version = "8.0.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-objstorage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LGKTH+hWEWUDI6zeE7MJz/SVOe1ns7JHyUfpTS9fGMw=";
+    hash = "sha256-DcCFyoT7zcpzMuVqBihOGapD+PZZ4pOUP/rYNCxnv04=";
   };
 
   postPatch = ''
