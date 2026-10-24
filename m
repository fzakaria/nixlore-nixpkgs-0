From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiothreads: 1.1.1 -> 1.1.4
Date: Sat, 24 Oct 2026 15:54:45 +0000
Message-ID: <578359.patch.87df8682fe5b@nixpkgs.nixlore.dev>
In-Reply-To: <578359@nixpkgs.nixlore.dev>
References: <578359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578359/commits/87df8682fe5ba1b66599546d383746cc6af251ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/aiothreads/compare/1.1.1...1.1.4

Changelog: https://github.com/mosquito/aiothreads/releases/tag/1.1.4
---
 pkgs/development/python-modules/aiothreads/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiothreads/default.nix b/pkgs/development/python-modules/aiothreads/default.nix
index c3ab811f4adb..9662bd941086 100644
--- a/pkgs/development/python-modules/aiothreads/default.nix
+++ b/pkgs/development/python-modules/aiothreads/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiothreads";
-  version = "1.1.1";
+  version = "1.1.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mosquito";
     repo = "aiothreads";
     tag = finalAttrs.version;
-    hash = "sha256-dK9aDfrIfoFbqq2mvzysy3xAyE/Qhs6cbTmxGzc72hU=";
+    hash = "sha256-5s1CGoq7z78Fq9YPiTI+XcPKqsE/lBcv8XL+xhv00KY=";
   };
 
   build-system = [ hatchling ];
