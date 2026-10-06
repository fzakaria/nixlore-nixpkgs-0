From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaup-rs: 0.4.22 -> 0.4.23
Date: Tue, 06 Oct 2026 21:52:38 +0000
Message-ID: <571076.patch.547ca8f6f2da@nixpkgs.nixlore.dev>
In-Reply-To: <571076@nixpkgs.nixlore.dev>
References: <571076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571076/commits/547ca8f6f2da22608585452b96a5c152be434aa4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/faup-rs/compare/pyfaup-rs-v0.4.22...pyfaup-rs-v0.4.23

Changelog: https://github.com/ail-project/faup-rs/releases/tag/pyfaup-rs-pyfaup-rs-v0.4.23
---
 pkgs/development/python-modules/pyfaup-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaup-rs/default.nix b/pkgs/development/python-modules/pyfaup-rs/default.nix
index 44de71026773..7937348cef35 100644
--- a/pkgs/development/python-modules/pyfaup-rs/default.nix
+++ b/pkgs/development/python-modules/pyfaup-rs/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaup-rs";
-  version = "0.4.22";
+  version = "0.4.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "faup-rs";
     tag = "pyfaup-rs-v${finalAttrs.version}";
-    hash = "sha256-Ylggklaqwz9/Hv4OPSaaPGRVBEnMTXqffCT9+Q/iA9c=";
+    hash = "sha256-lxNvc/haAYB4PcNaXVzkvYltNXIYP456mOdUEG1t26A=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-tFXKHQT+4T4HAJirrv7hWs9YQRTO9/xoZ6H/oaYPsSs=";
+    hash = "sha256-/BK9uURahp/tyeWL8qcn58E31ZsUETxBSp49KWJ5hZ4=";
   };
 
   buildAndTestSubdir = "python";
