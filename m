From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-resourcemanager: 0.11.0 -> 0.11.1
Date: Fri, 09 Oct 2026 22:45:29 +0000
Message-ID: <572277.patch.c68cc65aef7a@nixpkgs.nixlore.dev>
In-Reply-To: <572277@nixpkgs.nixlore.dev>
References: <572277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572277/commits/c68cc65aef7a98ff331572e8b73746282255d0b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stackit-resourcemanager/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-resourcemanager/default.nix b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
index 31b1dbbb6ecd..1c5f9c30bc2f 100644
--- a/pkgs/development/python-modules/stackit-resourcemanager/default.nix
+++ b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-resourcemanager";
-  version = "0.11.0";
+  version = "0.11.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_resourcemanager";
     inherit (finalAttrs) version;
-    hash = "sha256-BGAL2riV24uUzBfjIxuWHWkdADwRHZi8eb0YjdSE2NQ=";
+    hash = "sha256-o17wo/xevH+iKtrwHjsNAiCRUNnNCn2v9xz2L+WtcAo=";
   };
 
   build-system = [ hatchling ];
