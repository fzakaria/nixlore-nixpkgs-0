From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hvt: 0.3.0 -> 0.4.0
Date: Fri, 04 Dec 2026 22:06:07 +0000
Message-ID: <597687.patch.78764d8fe233@nixpkgs.nixlore.dev>
In-Reply-To: <597687@nixpkgs.nixlore.dev>
References: <597687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597687/commits/78764d8fe2337a3cdc4e86de1850b96f82a4b800
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/hvt/compare/0.3.0...0.4.0

Changelog: https://github.com/affolter-engineering/hvt/releases/tag/0.4.0
---
 pkgs/by-name/hv/hvt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hv/hvt/package.nix b/pkgs/by-name/hv/hvt/package.nix
index 4884eb674451..8ee7ddc55326 100644
--- a/pkgs/by-name/hv/hvt/package.nix
+++ b/pkgs/by-name/hv/hvt/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hvt";
-  version = "0.3.0";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "hvt";
     tag = finalAttrs.version;
-    hash = "sha256-YXF7wEir2ofmzvPvshOE0lVqJ24WCFOTyE71CDgB9MU=";
+    hash = "sha256-1WV/ioc6ZpatKFH16BA2uBCo1S8UhLC0l8I/d3EutB4=";
   };
 
-  cargoHash = "sha256-1MWL27NqsAH1GhetRhg4n6mIufbMyXTCFOzpmdszWOw=";
+  cargoHash = "sha256-7omC/Z17n5v/Bt4LTj3RfjZAptRS6majaoRGyJ4Fw08=";
 
   nativeBuildInputs = [ pkg-config ];
 
