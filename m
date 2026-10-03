From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kserve: 0.20.0 -> 0.21.0
Date: Sat, 03 Oct 2026 08:32:16 +0000
Message-ID: <569708.patch.47608715b897@nixpkgs.nixlore.dev>
In-Reply-To: <569708@nixpkgs.nixlore.dev>
References: <569708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569708/commits/47608715b89702c223def04d0bd1582a9d317ea2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kserve/kserve/compare/v0.20.0...v0.21.0

Changelog: https://github.com/kserve/kserve/releases/tag/v0.21.0
---
 pkgs/development/python-modules/kserve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index 3070fdca5812..0402cdd01f03 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -60,7 +60,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kserve";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -68,7 +68,7 @@ buildPythonPackage (finalAttrs: {
     owner = "kserve";
     repo = "kserve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XSEdhYrsSdrKjHnFCoMPoS0nAZ+Fa8JGj+izVw3wl0o=";
+    hash = "sha256-V8x9TZ6p21ttvZvs9H2iiTnUDrAGOmgoDpxeo1ZD8aI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/kserve";
