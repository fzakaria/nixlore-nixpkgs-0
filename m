From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.caido-server-auth: 0.1.2 -> 0.1.3
Date: Tue, 06 Oct 2026 20:55:59 +0000
Message-ID: <571047.patch.e955e5980360@nixpkgs.nixlore.dev>
In-Reply-To: <571047@nixpkgs.nixlore.dev>
References: <571047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571047/commits/e955e59803606e33f615be281b52c8cf47958871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caido-server-auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-server-auth/default.nix b/pkgs/development/python-modules/caido-server-auth/default.nix
index 3cfd2424a23c..d13f58306b0d 100644
--- a/pkgs/development/python-modules/caido-server-auth/default.nix
+++ b/pkgs/development/python-modules/caido-server-auth/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caido-server-auth";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "caido_server_auth";
     inherit (finalAttrs) version;
-    hash = "sha256-6ywl6d4VBidgtoES9djprWPusTIlGLkMGgEZppp1JKQ=";
+    hash = "sha256-XuqlS9X4y4QMRK+jHLpiiuzMyEXJZScT7RAodHwxsHA=";
   };
 
   postPatch = ''
