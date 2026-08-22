From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.lance-namespace: 0.9.0 -> 0.11.1
Date: Sat, 22 Aug 2026 02:05:08 +0000
Message-ID: <555274.patch.1d9709587ac3@nixpkgs.nixlore.dev>
In-Reply-To: <555274@nixpkgs.nixlore.dev>
References: <555274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555274/commits/1d9709587ac319399b17c8f94412c9ae26ca101d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lance-namespace/compare/v0.9.0...v0.11.1
---
 pkgs/development/python-modules/lance-namespace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lance-namespace/default.nix b/pkgs/development/python-modules/lance-namespace/default.nix
index 371949cc66fc..a32d8dcf2ac2 100644
--- a/pkgs/development/python-modules/lance-namespace/default.nix
+++ b/pkgs/development/python-modules/lance-namespace/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lance-namespace";
-  version = "0.9.0";
+  version = "0.11.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lance-namespace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8BfKK7k7NDptFYjaJ312QID/tIr24y3oGTmxHz/b2w0=";
+    hash = "sha256-eiuUY207P7rod7hYk+MVDarr+4tk/pWUqwz6jUEO3UY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/lance_namespace";
