From: "Brian Lee" <blee@satstack.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] albyhub: fix previous update by nixpkgs-update
Date: Sun, 10 Aug 2025 06:16:20 +0000
Message-ID: <432448.patch.2c7e951c1a7a@nixpkgs.nixlore.dev>
In-Reply-To: <432448@nixpkgs.nixlore.dev>
References: <432448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432448/commits/2c7e951c1a7abc94a5eaddd0de62f6147251375f
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/albyhub/ldk-node-go/default.nix | 6 +++---
 pkgs/by-name/al/albyhub/ldk-node/default.nix    | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
index a01ee2ffcb67..1500fc7b3e11 100644
--- a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
+++ b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "ldk-node-go";
-  version = "0-unstable-2025-06-30";
+  version = "0-unstable-2025-07-18";
 
   src = fetchFromGitHub {
     owner = "getAlby";
     repo = "ldk-node-go";
-    rev = "fc4853954f5259762ec91e6627f371a7a1241b08";
-    hash = "sha256-M96Yx4jEIKa83gKx4ofWh19QZFUxSdwH2J8h1aIrbys=";
+    rev = "503d48dfa69f79bdd6e6aba91be9054456ca7589";
+    hash = "sha256-cApPjYxBh0TiK168ISDQNSX5dT9AZPhd0ZGS3306lKw=";
   };
 
   vendorHash = null;
diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
index 800618bd28e3..3da904b110a1 100644
--- a/pkgs/by-name/al/albyhub/ldk-node/default.nix
+++ b/pkgs/by-name/al/albyhub/ldk-node/default.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ldk-node";
-  version = "0-unstable-2025-06-30";
+  version = "0-unstable-2025-07-18";
 
   src = fetchFromGitHub {
     owner = "getAlby";
     repo = "ldk-node";
-    rev = "b00326e36445312a55f9fb583a8b54cc5763b6bf";
-    hash = "sha256-SDuHM7aawLXGSUxsKMlU0iH5+xs35VULX4vDGkS6xMA=";
+    rev = "7ada683f2edf05207caf88ba79ce2f857a9646c7";
+    hash = "sha256-y4yU+sRuyFmspy0HA7qxfbrYG9FQw6HCKwSVNFEXA+I=";
   };
 
   buildFeatures = [ "uniffi" ];
 
-  cargoHash = "sha256-ONlN5xMU4A7ZTF4+XRbs5qAv8xQVYuMsU0bnD8Eh2gE=";
+  cargoHash = "sha256-hNiI14N2AlMOtU6HaXMBV7tVqdkVpA3NXZvHvpa1Kio=";
 
   # Skip tests because they download bitcoin-core and electrs zip files, and then fail
   doCheck = false;
