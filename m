From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spade: 0.20.0 -> 0.21.0
Date: Thu, 12 Nov 2026 21:42:59 +0000
Message-ID: <587391.patch.dd6a1d30b7f0@nixpkgs.nixlore.dev>
In-Reply-To: <587391@nixpkgs.nixlore.dev>
References: <587391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587391/commits/dd6a1d30b7f06cc5e383f5ecb63a8077723484a8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/spade-lang/spade.git/compare/v0.20.0...0.21.0

Changelog: https://codeberg.org/spade-lang/spade/src/branch/main/CHANGELOG.md
---
 pkgs/by-name/sp/spade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 619dab16411f..56b40a1b3608 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -18,18 +18,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "spade";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromCodeberg {
     owner = "spade-lang";
     repo = "spade";
     rev = "v${version}";
-    hash = "sha256-POMt+uTSaP+XADFbAwWLxzm6FZiyoMIrDFfTtBMPIgs=";
+    hash = "sha256-NzPF0AtqylQTgFVDtipHZt06rGRPXkHfR708UoxOpHE=";
     # only needed for vatch, which contains test data
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-j/h9UzcsojELd/bYX6/w54PwuqMViEAOKE9tsmQOhXY=";
+  cargoHash = "sha256-PFupzHsIv8X1umYFcvXK5+tMBANw7d5La5VAPtKe4X8=";
 
   # TODO: somehow respect https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript-commit
   passthru.updateScript = _experimental-update-script-combinators.sequence [
