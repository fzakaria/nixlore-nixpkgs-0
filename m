From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.2.1 -> 0.5.0
Date: Wed, 18 Nov 2026 01:24:52 +0000
Message-ID: <589715.patch.043bdbd33bf0@nixpkgs.nixlore.dev>
In-Reply-To: <589715@nixpkgs.nixlore.dev>
References: <589715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589715/commits/043bdbd33bf050aaa3253d8ec84b6795699a8bd3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nestho/impacket-rs/compare/v0.2.1...v0.5.0

Changelog: https://github.com/nestho/impacket-rs/blob/refs/tags/v0.5.0/CHANGELOG.md
---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index f807b9edd325..6d47d8bbc5f7 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.2.1";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eStw3Pg+Y+q7FfWLC1EEW/tC3B436Ejf9AgR6OQvJhY=";
+    hash = "sha256-SBRE5DHQzd0cIkNQeikDnh8YE8eTkaoX0tJ/z1rVJRg=";
   };
 
-  cargoHash = "sha256-TCD5LmVPAotGrAzaRjOHXZnL9CVYIkq1xPy7bOsEaCY=";
+  cargoHash = "sha256-xAyh8aOxS/GrEDbsNqf3maEUAhIFZ+BQ8q7xnwg6oNI=";
 
   passthru.updateScript = nix-update-script { };
 
