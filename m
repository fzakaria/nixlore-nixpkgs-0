From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rumdl: 0.1.7 -> 0.1.8
Date: Sun, 01 Feb 2026 02:53:01 +0000
Message-ID: <485818.patch.f7d4f327f4a4@nixpkgs.nixlore.dev>
In-Reply-To: <485818@nixpkgs.nixlore.dev>
References: <485818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485818/commits/f7d4f327f4a4e3c59ecbcdd58bb4b6241fd05164
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rvben/rumdl/compare/v0.1.7...v0.1.8

Release: https://github.com/rvben/rumdl/releases/tag/v0.1.8
(cherry picked from commit d2c4a8bb899a32cad09e0b043c4a084eb3616d4c)
---
 pkgs/by-name/ru/rumdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index a4859ce99c50..ec97b959f482 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zTdhXUc221G1kXHu7dXnF14b85tnvsqosDSUlRG1vpI=";
+    hash = "sha256-W6+4InVhfROlH0IwtmPanxc0OAl4rooiuz8lKAFRRoI=";
   };
 
-  cargoHash = "sha256-P0QIsTcqmO4f7DeKQe66suemnUI6ztD1hvfKAN4ttJE=";
+  cargoHash = "sha256-ATODqtHCNEZcYm2CdvrHz8L1c+AcKfXkUGhVbUyW9Wg=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
