From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pure-magic-rs: 0.5.1 -> 0.6.0
Date: Thu, 05 Nov 2026 08:55:05 +0000
Message-ID: <583526.patch.284d817aaf1d@nixpkgs.nixlore.dev>
In-Reply-To: <583526@nixpkgs.nixlore.dev>
References: <583526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583526/commits/284d817aaf1d6e7020a8bf62eb1d2d7cf9c5fc09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qjerome/magic-rs/compare/pure-magic-rs-v0.5.1...pure-magic-rs-v0.6.0
---
 pkgs/development/python-modules/pure-magic-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pure-magic-rs/default.nix b/pkgs/development/python-modules/pure-magic-rs/default.nix
index 034d41d12c1d..0ae216e92307 100644
--- a/pkgs/development/python-modules/pure-magic-rs/default.nix
+++ b/pkgs/development/python-modules/pure-magic-rs/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pure-magic-rs";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,12 +16,12 @@ buildPythonPackage (finalAttrs: {
     owner = "qjerome";
     repo = "magic-rs";
     tag = "pure-magic-rs-v${finalAttrs.version}";
-    hash = "sha256-NeFqBdxB4cYSrhA44dnr8n7kcrF/CdCcejO3im5RcpQ=";
+    hash = "sha256-l8+mbMvX1Od/A2O0e4oaknCT48ON9juSPkkrY8Hu0B0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-HFpI7kNKH4ctDyJtB1Rvg/3act5vwWcxLd2DJ4W9JbY=";
+    hash = "sha256-Tpj3mNH6QtnOy8fHoW+ckwEzfyxE4Q/5qESl1DAAAOE=";
   };
 
   buildAndTestSubdir = "python";
