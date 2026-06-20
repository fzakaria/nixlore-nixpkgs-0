From: "isakgb" <33453353+isakgb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-pgrx_0_12_6: drop
Date: Sat, 20 Jun 2026 19:35:01 +0000
Message-ID: <533695.patch.7ad52aa20e1b@nixpkgs.nixlore.dev>
In-Reply-To: <533695@nixpkgs.nixlore.dev>
References: <533695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533695/commits/7ad52aa20e1bb608b54532638cf9ccd76665c72c
X-GitHub-Login: isakgb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/pinned.nix | 6 ------
 pkgs/top-level/all-packages.nix                   | 1 -
 2 files changed, 7 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
index a061dc275c1a..77d623d4902d 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
@@ -1,11 +1,5 @@
 # nixpkgs-update: no auto update
 {
-  cargo-pgrx_0_12_6 = {
-    version = "0.12.6";
-    hash = "sha256-7aQkrApALZe6EoQGVShGBj0UIATnfOy2DytFj9IWdEA=";
-    cargoHash = "sha256-pnMxWWfvr1/AEp8DvG4awig8zjdHizJHoZ5RJA8CL08=";
-  };
-
   cargo-pgrx_0_16_0 = {
     version = "0.16.0";
     hash = "sha256-emNR7fXNVD9sY/Mdno7mwpH6l/7AD28cBUsFRn9je50=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9e5f3d717f..748f61a2ba44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4197,7 +4197,6 @@ with pkgs;
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
   inherit (callPackages ../development/tools/rust/cargo-pgrx { })
-    cargo-pgrx_0_12_6
     cargo-pgrx_0_16_0
     cargo-pgrx_0_16_1
     cargo-pgrx_0_17_0
