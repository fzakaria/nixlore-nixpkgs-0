From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.7.2 -> 0.10.0
Date: Mon, 07 Dec 2026 00:29:18 +0000
Message-ID: <598521.patch.b7a1c1c14927@nixpkgs.nixlore.dev>
In-Reply-To: <598521@nixpkgs.nixlore.dev>
References: <598521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598521/commits/b7a1c1c149275ef4860bf35d2893bbfeb1bcbaa0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nestho/impacket-rs/compare/v0.7.2...v0.10.0

Changelog: https://github.com/nestho/impacket-rs/blob/refs/tags/v0.10.0/CHANGELOG.md
---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index 224ba853fca0..37fb3341c96d 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.7.2";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U/4KkjgBSVcBTIo0CpUOvpiUtYDUItse/3Bp+8EXbuw=";
+    hash = "sha256-2DfnMVVILY213NGQnSpvKzacSirJYVUkTbqG9o394J4=";
   };
 
-  cargoHash = "sha256-D1b+wPVAQlRwK9QLKPz5770d47GBQJGh/ihubGOlHCY=";
+  cargoHash = "sha256-+lbKdppw6e2ej7cmOzcllh4JU31TteVLLJAYK0sKRkE=";
 
   passthru.updateScript = nix-update-script { };
 
