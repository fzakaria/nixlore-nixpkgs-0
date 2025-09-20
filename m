From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sniprun: 1.3.18 -> 1.3.19
Date: Sat, 20 Sep 2025 20:56:30 +0000
Message-ID: <444772.patch.85e4f119454c@nixpkgs.nixlore.dev>
In-Reply-To: <444772@nixpkgs.nixlore.dev>
References: <444772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444772/commits/85e4f119454c115c5e450c85536b0cb30aea275a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/michaelb/sniprun/compare/v1.3.18...v1.3.19

Changelog: https://github.com/michaelb/sniprun/blob/v1.3.19/CHANGELOG.md
---
 .../editors/vim/plugins/non-generated/sniprun/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
index f5c0914a5db8..d8a61270235a 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
@@ -18,18 +18,18 @@
   nix-update-script,
 }:
 let
-  version = "1.3.18";
+  version = "1.3.19";
   src = fetchFromGitHub {
     owner = "michaelb";
     repo = "sniprun";
     tag = "v${version}";
-    hash = "sha256-2Q7Jnt7pVCuNne442KPh2cSjA6V6WSZkgUj99UpmnOM=";
+    hash = "sha256-a2hEV83NOnt+9BwDk94Ns+rIC9DeHFdu2dZG1XPtdnY=";
   };
   sniprun-bin = rustPlatform.buildRustPackage {
     pname = "sniprun-bin";
     inherit version src;
 
-    cargoHash = "sha256-cu7wn75rQcwPLjFl4v05kVMsiCD0mAlIBt49mvIaPPU=";
+    cargoHash = "sha256-Ps9Ugq8ISbuXO3Dxo1WQUVPCxf24oSHvem2Xg0sIgOQ=";
 
     nativeBuildInputs = [ makeWrapper ];
 
