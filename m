From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] ironcalc: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:34 +0000
Message-ID: <571730.patch.4b86e3cbbe15@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/4b86e3cbbe154fa0cb5dab33c48198ca85780a44
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironcalc/frontend.nix | 1 -
 pkgs/by-name/ir/ironcalc/package.nix  | 2 --
 2 files changed, 3 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend.nix
index fb3d8595253a..ef558c39091d 100644
--- a/pkgs/by-name/ir/ironcalc/frontend.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend.nix
@@ -90,7 +90,6 @@ let
     '';
 
     __structuredAttrs = true;
-    strictDeps = true;
 
     meta = ironcalc.meta // {
       description = "Ironcalc wasm bindings";
diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index c1f998745787..8247b4765f01 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -55,7 +55,6 @@ let
     cargoHash = "sha256-46IwZJI9AOs+IQFbfz89A2yIi5db7rVMVNsO9W+tn+c=";
 
     __structuredAttrs = true;
-    strictDeps = true;
 
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [
@@ -92,7 +91,6 @@ let
     ];
 
     __structuredAttrs = true;
-    strictDeps = true;
 
     nativeBuildInputs = [
       pkg-config
