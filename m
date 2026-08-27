From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-rdme: 2.2.1 -> 2.2.2
Date: Thu, 27 Aug 2026 19:13:52 +0000
Message-ID: <557130.patch.d93747f3d664@nixpkgs.nixlore.dev>
In-Reply-To: <557130@nixpkgs.nixlore.dev>
References: <557130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557130/commits/d93747f3d6647a6a3b3ef372c87f488d24e76a19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-rdme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-rdme/package.nix b/pkgs/by-name/ca/cargo-rdme/package.nix
index aa20c876aa1f..4564572922dd 100644
--- a/pkgs/by-name/ca/cargo-rdme/package.nix
+++ b/pkgs/by-name/ca/cargo-rdme/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-rdme";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uL6jZiQc/MZsn7H/cakZBMoH1phEQm6GR5v+WxnuaBw=";
+    hash = "sha256-Bj4NStDf3MOy2+nqqZU1FDDHE2/2WjeAuLjw/d+dplk=";
   };
 
-  cargoHash = "sha256-Q4D4ZvEKptLsnmn9/usPg5ZLse7yrXyZPTBsLpbhZWE=";
+  cargoHash = "sha256-ZxY9i7MB7SFE9CaMS0WY4GfpPlC6TUNQRYQuvP6PCbA=";
 
   meta = {
     description = "Cargo command to create the README.md from your crate's documentation";
