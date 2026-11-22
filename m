From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlx-cli: 0.9.0 -> 0.9.1
Date: Sun, 22 Nov 2026 16:03:28 +0000
Message-ID: <591774.patch.0fe6c2820fa3@nixpkgs.nixlore.dev>
In-Reply-To: <591774@nixpkgs.nixlore.dev>
References: <591774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591774/commits/0fe6c2820fa37272893b4eb22e292c808b79471b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlx-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqlx-cli/package.nix b/pkgs/by-name/sq/sqlx-cli/package.nix
index f33754e4213e..9862347edc15 100644
--- a/pkgs/by-name/sq/sqlx-cli/package.nix
+++ b/pkgs/by-name/sq/sqlx-cli/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sqlx-cli";
-  version = "0.9.0";
+  version = "0.9.1";
 
   # Upstream stopped shipping a Cargo.lock starting with the v0.9.0 release
   # https://github.com/transact-rs/sqlx/blob/v0.9.0/CHANGELOG.md#cargolock-removed-from-tracking
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XariusjsCgn0Qai0XWtr7EzSzDDTp1cCzjff1kJNO9Y=";
+    hash = "sha256-/79FV0dejidwYAErgzJIyAxxdsb923yQEJYoyUsUmXA=";
   };
 
-  cargoHash = "sha256-pHaMKuB9v3fjbgeVyLyRtfoQ9BkE6z+TjDfdBaVdbXM=";
+  cargoHash = "sha256-UBVSIIbcRf6nwgn+iMSOkWBCmS8qgEnDUEo88ALb3MY=";
 
   buildNoDefaultFeatures = true;
   buildFeatures = [
