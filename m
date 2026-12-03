From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hvt: 0.2.1 -> 0.3.0
Date: Thu, 03 Dec 2026 17:28:32 +0000
Message-ID: <597127.patch.9c076c48394d@nixpkgs.nixlore.dev>
In-Reply-To: <597127@nixpkgs.nixlore.dev>
References: <597127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597127/commits/9c076c48394d13eed90ab1a30983cdd661fe8d69
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/hvt/compare/0.2.1...0.3.0

Changelog: https://github.com/affolter-engineering/hvt/releases/tag/0.3.0
---
 pkgs/by-name/hv/hvt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hv/hvt/package.nix b/pkgs/by-name/hv/hvt/package.nix
index 3f13c02de967..4884eb674451 100644
--- a/pkgs/by-name/hv/hvt/package.nix
+++ b/pkgs/by-name/hv/hvt/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hvt";
-  version = "0.2.1";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "hvt";
     tag = finalAttrs.version;
-    hash = "sha256-v2OKuUxl8bAM1CuFUw67ZPS4hjNmYxBJOB0vP7+mTlk=";
+    hash = "sha256-YXF7wEir2ofmzvPvshOE0lVqJ24WCFOTyE71CDgB9MU=";
   };
 
-  cargoHash = "sha256-dXFeeJuIZX/FKQgB99n4e8Rh4UavlTh8BjGWJ8DQRVw=";
+  cargoHash = "sha256-1MWL27NqsAH1GhetRhg4n6mIufbMyXTCFOzpmdszWOw=";
 
   nativeBuildInputs = [ pkg-config ];
 
