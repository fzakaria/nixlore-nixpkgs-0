From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-data: 1.5.21 -> 1.5.22
Date: Wed, 30 Sep 2026 22:20:15 +0000
Message-ID: <568800.patch.0baad1165782@nixpkgs.nixlore.dev>
In-Reply-To: <568800@nixpkgs.nixlore.dev>
References: <568800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568800/commits/0baad11657826ee85750e5002bd6f12424d7b14d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oelint-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-data/default.nix b/pkgs/development/python-modules/oelint-data/default.nix
index d8b9dfbfcee7..86d881557074 100644
--- a/pkgs/development/python-modules/oelint-data/default.nix
+++ b/pkgs/development/python-modules/oelint-data/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-data";
-  version = "1.5.21";
+  version = "1.5.22";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "priv-kweihmann";
     repo = "oelint-data";
     tag = finalAttrs.version;
-    hash = "sha256-aMcmWHQvCpQMZoLHbdU+J/V7YnWqX4oj9porSKTT+AI=";
+    hash = "sha256-p+P5S3PyipVoRwLAjEf+LXjXCoQhK9EWjkYD6C6Hmkc=";
   };
 
   build-system = [
