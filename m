From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.6.0 -> 0.7.0
Date: Mon, 30 Nov 2026 20:06:22 +0000
Message-ID: <595767.patch.b24552a4a299@nixpkgs.nixlore.dev>
In-Reply-To: <595767@nixpkgs.nixlore.dev>
References: <595767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595767/commits/b24552a4a2993913bd547956591a2c0f13894ea5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nestho/impacket-rs/compare/v0.6.0...v0.7.0

Changelog: https://github.com/nestho/impacket-rs/blob/refs/tags/v0.7.0/CHANGELOG.md
---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index 5648ca6405f5..b2b3f70dc7f2 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.6.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bu98N2Egw3/Y0iWQawif8RXHD0ewSI3z/Jf/JHWdj3k=";
+    hash = "sha256-b3pC/mT6JXcNdDsq4THSfBgEpXKWqYkDYZtuwKNE6m8=";
   };
 
-  cargoHash = "sha256-Dctpo0iml4zSLn3ZBdCCWTji+LS4CH2E3eFQp7JGrfI=";
+  cargoHash = "sha256-gMfu79EkgL0RvdgHRZ7RyFUOaxn9DcdKVlTX6gE2PTc=";
 
   passthru.updateScript = nix-update-script { };
 
