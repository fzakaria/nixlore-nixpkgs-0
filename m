From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrode-scanner: 0.5.3 -> 0.5.4
Date: Sun, 15 Nov 2026 02:55:20 +0000
Message-ID: <588452.patch.8f9576763e4f@nixpkgs.nixlore.dev>
In-Reply-To: <588452@nixpkgs.nixlore.dev>
References: <588452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588452/commits/8f9576763e4f49b2e96453f3e7b27896cbe1ea60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ul0gic/corrode/compare/v0.5.3...v0.5.4

Changelog: https://github.com/ul0gic/corrode/releases/tag/v0.5.4
---
 pkgs/by-name/co/corrode-scanner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corrode-scanner/package.nix b/pkgs/by-name/co/corrode-scanner/package.nix
index cdbbb7bf5d35..478f3d1b01db 100644
--- a/pkgs/by-name/co/corrode-scanner/package.nix
+++ b/pkgs/by-name/co/corrode-scanner/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "corrode-scanner";
-  version = "0.5.3";
+  version = "0.5.4";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ul0gic";
     repo = "corrode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ucMNdl4TIl4TnGrkQXxO9ZNkYXrDD5Kto8NbWeT3IKI=";
+    hash = "sha256-OMMDD/J1V33DpaNGJooiiCmbU+W11JweGs7fsb0XgR4=";
   };
 
-  cargoHash = "sha256-0iKzigRLfnepGs2DMnYEWA4FwfRUegu+i64EbE881Qs=";
+  cargoHash = "sha256-Pqs/hB2N59W8aiy/btWL1KQ68JPrczLXYX1deI4mdR0=";
 
   nativeBuildInputs = [ pkg-config ];
 
