From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-objstorage: 9.0.0 -> 9.3.0
Date: Fri, 11 Dec 2026 08:48:48 +0000
Message-ID: <600682.patch.b98d1e7bfad5@nixpkgs.nixlore.dev>
In-Reply-To: <600682@nixpkgs.nixlore.dev>
References: <600682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600682/commits/b98d1e7bfad5f7bb80a038c61dc79e94c9f809df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-objstorage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-objstorage/default.nix b/pkgs/development/python-modules/swh-objstorage/default.nix
index c3dfed2c6935..5787a529a006 100644
--- a/pkgs/development/python-modules/swh-objstorage/default.nix
+++ b/pkgs/development/python-modules/swh-objstorage/default.nix
@@ -54,7 +54,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-objstorage";
-  version = "9.0.0";
+  version = "9.3.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-objstorage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DcCFyoT7zcpzMuVqBihOGapD+PZZ4pOUP/rYNCxnv04=";
+    hash = "sha256-qfm7dL3ApdL21CAd/CkzCqASmjFDl+ymO51W0R5dNLk=";
   };
 
   postPatch = ''
