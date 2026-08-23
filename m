From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.cbor2: 6.1.3 -> 6.1.4
Date: Sun, 23 Aug 2026 23:51:42 +0000
Message-ID: <555900.patch.01f25a11a181@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/01f25a11a181312b8193b3b65117ce5c3370ad18
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agronholm/cbor2/compare/6.1.3...6.1.4

Changelog: https://github.com/agronholm/cbor2/releases/tag/6.1.4
---
 pkgs/development/python-modules/cbor2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index fe400c474984..68f9e952f608 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cbor2";
-  version = "6.1.3";
+  version = "6.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agronholm";
     repo = "cbor2";
     tag = finalAttrs.version;
-    hash = "sha256-DAhMoWZ820bfa7u+Mu+uqQ+ci+ibxQGwP70t4eOCHg8=";
+    hash = "sha256-3NrqJFDuVfOJcqD1EJJYzhkAkyduhIAaph6PiyM6m3k=";
   };
 
   cargoRoot = "rust";
