From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pure-magic-rs: 0.4.3 -> 0.5.0
Date: Sun, 13 Sep 2026 06:52:23 +0000
Message-ID: <562797.patch.83d5336e3426@nixpkgs.nixlore.dev>
In-Reply-To: <562797@nixpkgs.nixlore.dev>
References: <562797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562797/commits/83d5336e342662287073f0ab7f804d75dafd4c2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qjerome/magic-rs/compare/pure-magic-rs-v0.4.3...pure-magic-rs-v0.5.0
---
 pkgs/development/python-modules/pure-magic-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pure-magic-rs/default.nix b/pkgs/development/python-modules/pure-magic-rs/default.nix
index 0f2f70b11575..4d8f8903209c 100644
--- a/pkgs/development/python-modules/pure-magic-rs/default.nix
+++ b/pkgs/development/python-modules/pure-magic-rs/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pure-magic-rs";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,12 +16,12 @@ buildPythonPackage (finalAttrs: {
     owner = "qjerome";
     repo = "magic-rs";
     tag = "pure-magic-rs-v${finalAttrs.version}";
-    hash = "sha256-cvCAiZSyB+9tNydfco9YGU5NA6Ja/SCsVeYJvuKitGo=";
+    hash = "sha256-9YYspquAyBTxHmRUJ2qrmgpndtyTa4A7rwSA6HAqM5M=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-wysI/3fxHJ+W6q36hFm7D0Jtimq5+tyLAb1KYUYQ6/U=";
+    hash = "sha256-sNQfWaWoN+VUSB9DVtt4MTwsxCEZQ3lzyIv9Fwi/Kfw=";
   };
 
   buildAndTestSubdir = "python";
