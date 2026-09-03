From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scaleway: 2.11.0 -> 2.12.0
Date: Thu, 03 Sep 2026 21:21:44 +0000
Message-ID: <559650.patch.dec9d4562371@nixpkgs.nixlore.dev>
In-Reply-To: <559650@nixpkgs.nixlore.dev>
References: <559650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559650/commits/dec9d45623711b48f8d8f7c84f5b92a0218bad50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scaleway/scaleway-sdk-python/compare/2.11.0...2.12.0

Changelog: https://github.com/scaleway/scaleway-sdk-python/blob/refs/tags/2.12.0/CHANGELOG.md
---
 pkgs/development/python-modules/scaleway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway/default.nix b/pkgs/development/python-modules/scaleway/default.nix
index b84b1d38c9f7..2019d185e422 100644
--- a/pkgs/development/python-modules/scaleway/default.nix
+++ b/pkgs/development/python-modules/scaleway/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway";
-  version = "2.11.0";
+  version = "2.12.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-v/dN0vLXr+vCobcrH9E6wXS61qMHsESHyL5BEpsJPkM=";
+    hash = "sha256-JvlCCy0RrOUGuwWcWqQdvRfCVtooNvkjpIBxb6NPOSY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
