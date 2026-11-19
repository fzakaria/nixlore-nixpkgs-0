From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.5.0 -> 0.6.0
Date: Thu, 19 Nov 2026 16:44:51 +0000
Message-ID: <590521.patch.5934094d6254@nixpkgs.nixlore.dev>
In-Reply-To: <590521@nixpkgs.nixlore.dev>
References: <590521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590521/commits/5934094d6254fde49fe03b2df199365705d09da1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nestho/impacket-rs/compare/v0.5.0...v0.6.0

Changelog: https://github.com/nestho/impacket-rs/blob/refs/tags/v0.6.0/CHANGELOG.md
---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index 6d47d8bbc5f7..5648ca6405f5 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.5.0";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SBRE5DHQzd0cIkNQeikDnh8YE8eTkaoX0tJ/z1rVJRg=";
+    hash = "sha256-bu98N2Egw3/Y0iWQawif8RXHD0ewSI3z/Jf/JHWdj3k=";
   };
 
-  cargoHash = "sha256-xAyh8aOxS/GrEDbsNqf3maEUAhIFZ+BQ8q7xnwg6oNI=";
+  cargoHash = "sha256-Dctpo0iml4zSLn3ZBdCCWTji+LS4CH2E3eFQp7JGrfI=";
 
   passthru.updateScript = nix-update-script { };
 
