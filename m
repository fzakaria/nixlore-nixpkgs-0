From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topcoat-cli: 0.8.1 -> 0.9.0
Date: Thu, 24 Sep 2026 21:00:38 +0000
Message-ID: <566640.patch.4b093c0b659c@nixpkgs.nixlore.dev>
In-Reply-To: <566640@nixpkgs.nixlore.dev>
References: <566640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566640/commits/4b093c0b659c602f3f6ba4bff811e11a3f21864c
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topcoat-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topcoat-cli/package.nix b/pkgs/by-name/to/topcoat-cli/package.nix
index 87b3d209604e..4eb7c29969dc 100644
--- a/pkgs/by-name/to/topcoat-cli/package.nix
+++ b/pkgs/by-name/to/topcoat-cli/package.nix
@@ -5,7 +5,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topcoat-cli";
-  version = "0.8.1";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -13,10 +13,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tokio-rs";
     repo = "topcoat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xRzxqaQ73wd7uUPffaaiH9EdPm10i4AM3Ml7N0OrjQg=";
+    hash = "sha256-BsirKja5/ZIW4L6bDqIP6NfF8kmdaLrOAyJ705epevI=";
   };
 
-  cargoHash = "sha256-btOlK33JgogZRy6cRwVJKYPBtAWtyNCf0pfqwtMRylQ=";
+  cargoHash = "sha256-/7P8JclH3jl1kOGOh2PMUJH8C9JOkYM64THBhLNrsCY=";
 
   cargoBuildFlags = [
     "-p"
