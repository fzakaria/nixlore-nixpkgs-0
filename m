From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rich-tables: 0.9.0 -> 0.10.0
Date: Mon, 03 Aug 2026 19:56:10 +0000
Message-ID: <548915.patch.551e9a7acc7b@nixpkgs.nixlore.dev>
In-Reply-To: <548915@nixpkgs.nixlore.dev>
References: <548915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548915/commits/551e9a7acc7b5279becc3242a5318851b2223dd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich-tables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index 7fd8038aa9d8..6e4ba6731692 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -26,14 +26,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "rich-tables";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snejus";
     repo = "rich-tables";
     tag = finalAttrs.version;
-    hash = "sha256-6sXWrFP8TDBcFaGCymsZfHL8bfsRbj63VZCeY1H6h/Y=";
+    hash = "sha256-LtmGvV3idKgQZcVGtRcwDmG5k7v+dTE1A07hmmrZSu0=";
   };
 
   build-system = [
