From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cwsandbox: 0.23.0 -> 1.7.0
Date: Sat, 29 Aug 2026 21:08:40 +0000
Message-ID: <557826.patch.b9e9cc6473c9@nixpkgs.nixlore.dev>
In-Reply-To: <557826@nixpkgs.nixlore.dev>
References: <557826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557826/commits/b9e9cc6473c9bdd519264c96bfe4c85ab2b535aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coreweave/cwsandbox-client/compare/v0.23.0...v1.7.0

Changelog: https://github.com/coreweave/cwsandbox-client/blob/v1.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/cwsandbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cwsandbox/default.nix b/pkgs/development/python-modules/cwsandbox/default.nix
index cfba92ff6376..97f44f37d234 100644
--- a/pkgs/development/python-modules/cwsandbox/default.nix
+++ b/pkgs/development/python-modules/cwsandbox/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cwsandbox";
-  version = "0.23.0";
+  version = "1.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "coreweave";
     repo = "cwsandbox-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y9rsuAXmpMok0ZqdLhAfavglXh5Hz4VPy1UByYMM1WA=";
+    hash = "sha256-D8Mklp9XKRWgVf8OCBZSfX7pngfBlG3jN1DasAQkVFg=";
   };
 
   build-system = [
