From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {nh,nh-unwrapped,nixos/nh}: add mdaniels5757 as co-maintainer
Date: Tue, 09 Dec 2025 00:47:20 +0000
Message-ID: <469136.patch.17a6b18eb6db@nixpkgs.nixlore.dev>
In-Reply-To: <469136@nixpkgs.nixlore.dev>
References: <469136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469136/commits/17a6b18eb6db41cd9e03d86cdafb87077b401aa2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix            | 1 +
 pkgs/by-name/nh/nh-unwrapped/package.nix | 1 +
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
 
diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 3eb80209f879..66715a6d6151 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -64,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nh";
     maintainers = with lib.maintainers; [
       NotAShelf
+      mdaniels5757
       viperML
     ];
   };
