From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] {nh,nixos/nh}: add mdaniels5757 as co-maintainer
Date: Wed, 10 Dec 2025 00:25:52 +0000
Message-ID: <469449.patch.f48ef8e17274@nixpkgs.nixlore.dev>
In-Reply-To: <469449@nixpkgs.nixlore.dev>
References: <469449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469449/commits/f48ef8e17274fa03bb7709d2076b723b65843048
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17a6b18eb6db41cd9e03d86cdafb87077b401aa2)
---
 nixos/modules/programs/nh.nix  | 1 +
 pkgs/by-name/nh/nh/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index f50e7a9dcea9..d40c445b2f6b 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -10,6 +10,7 @@ in
 {
   meta.maintainers = with lib.maintainers; [
     NotAShelf
+    mdaniels5757
     viperML
   ];
 
diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 2699bad2e981..506fb26c03bc 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -77,6 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nh";
     maintainers = with lib.maintainers; [
       NotAShelf
+      mdaniels5757
       midischwarz12
       viperML
     ];
