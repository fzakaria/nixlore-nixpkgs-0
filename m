From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scaleway-core: 2.11.0 -> 2.12.0
Date: Thu, 03 Sep 2026 21:21:45 +0000
Message-ID: <559650.patch.f8b103a61452@nixpkgs.nixlore.dev>
In-Reply-To: <559650@nixpkgs.nixlore.dev>
References: <559650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559650/commits/f8b103a61452a856de946a505fabc606366f70c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scaleway/scaleway-sdk-python/compare/2.11.0...2.12.0

Changelog: https://github.com/scaleway/scaleway-sdk-python/blob/refs/tags/2.12.0/CHANGELOG.md
---
 pkgs/development/python-modules/scaleway-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway-core/default.nix b/pkgs/development/python-modules/scaleway-core/default.nix
index 58636e4e8562..5b876590e1f7 100644
--- a/pkgs/development/python-modules/scaleway-core/default.nix
+++ b/pkgs/development/python-modules/scaleway-core/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway-core";
-  version = "2.11.0";
+  version = "2.12.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-v/dN0vLXr+vCobcrH9E6wXS61qMHsESHyL5BEpsJPkM=";
+    hash = "sha256-JvlCCy0RrOUGuwWcWqQdvRfCVtooNvkjpIBxb6NPOSY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
