From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air-formatter: 0.12.0 -> 0.13.0
Date: Mon, 02 Nov 2026 23:07:23 +0000
Message-ID: <582455.patch.2f40f273dfda@nixpkgs.nixlore.dev>
In-Reply-To: <582455@nixpkgs.nixlore.dev>
References: <582455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582455/commits/2f40f273dfda201c40c98d9a213c8f55437bde2d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/posit-dev/air/compare/0.12.0...0.13.0

Changelog: https://github.com/posit-dev/air/blob/0.13.0/CHANGELOG.md
---
 pkgs/by-name/ai/air-formatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
index ec2ca874aaf7..cef19fd6ca4e 100644
--- a/pkgs/by-name/ai/air-formatter/package.nix
+++ b/pkgs/by-name/ai/air-formatter/package.nix
@@ -8,17 +8,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "air-formatter";
-  version = "0.12.0";
+  version = "0.13.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "air";
     tag = finalAttrs.version;
-    hash = "sha256-w7A9fwH2d87KtvsfO4kmcTdsE2/UzFu8IybAeTHvYqM=";
+    hash = "sha256-/1xmTZ3gxIBELiXLRhyyIqgoge4vosGt4+KNmu6cOXM=";
   };
 
-  cargoHash = "sha256-vHxBFmXZ5UEs0XPiXYhFcHvM0UFrwKtccTmXDVKEwM4=";
+  cargoHash = "sha256-u3XZjwDwOk4ddgpFBZWIAmepRjcZx6NJNogQWQeRZag=";
 
   useNextest = true;
 
