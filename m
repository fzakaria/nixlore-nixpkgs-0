From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seaweedfs: 4.55 -> 4.56
Date: Sat, 05 Dec 2026 17:18:09 +0000
Message-ID: <598032.patch.e4af611a3df7@nixpkgs.nixlore.dev>
In-Reply-To: <598032@nixpkgs.nixlore.dev>
References: <598032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598032/commits/e4af611a3df72f0dc1b62432277e1c8306aec845
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-vector/package.nix | 2 +-
 pkgs/by-name/se/seaweedfs-volume/package.nix | 2 +-
 pkgs/by-name/se/seaweedfs-worker/package.nix | 2 +-
 pkgs/by-name/se/seaweedfs/package.nix        | 6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs-vector/package.nix b/pkgs/by-name/se/seaweedfs-vector/package.nix
index 0d78aa648624..fcebcbe02234 100644
--- a/pkgs/by-name/se/seaweedfs-vector/package.nix
+++ b/pkgs/by-name/se/seaweedfs-vector/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/seaweed-vector";
 
-  cargoHash = "sha256-tskJ74uWGm9lQb0tRxnudrA4qhKR2LpDMnSR16bD9bA=";
+  cargoHash = "sha256-8NFDV5flnpD2lfrhCohiZtebBhLL/PvHwB0BPOwTT20=";
 
   env.PROTOC = lib.getExe protobuf;
 
diff --git a/pkgs/by-name/se/seaweedfs-volume/package.nix b/pkgs/by-name/se/seaweedfs-volume/package.nix
index fedc7e1d5ef3..a7ba1c62b318 100644
--- a/pkgs/by-name/se/seaweedfs-volume/package.nix
+++ b/pkgs/by-name/se/seaweedfs-volume/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/seaweed-volume";
 
-  cargoHash = "sha256-mwuuXOlyI32OVyeWiO49LOrdlEPhVhxhYvOKZL6exDk=";
+  cargoHash = "sha256-QRmnDiZteyeSDY0+XkAJSxEEn6QpdylgPRX1D5tUO4I=";
 
   env.PROTOC = lib.getExe protobuf;
 
diff --git a/pkgs/by-name/se/seaweedfs-worker/package.nix b/pkgs/by-name/se/seaweedfs-worker/package.nix
index 5c2d383730cf..62bcce53ec3e 100644
--- a/pkgs/by-name/se/seaweedfs-worker/package.nix
+++ b/pkgs/by-name/se/seaweedfs-worker/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/seaweed-worker";
 
-  cargoHash = "sha256-tVmJYbUYv2ivVWPgGMgwgaOSaY0ZqGZvoJZfMUHker8=";
+  cargoHash = "sha256-4sdAnRtorWoPjEKJuYtvpc1vbOV61jRh8bI2pprsvxk=";
 
   env.PROTOC = lib.getExe protobuf;
 
diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index d1937e294b00..29e32f8bac62 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "4.55";
+  version = "4.56";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
@@ -23,10 +23,10 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
       popd
     '';
-    hash = "sha256-QCmAIOgyZDS/ABg6A/hqoLiOYPZ88XGSUFD/MGkfr54=";
+    hash = "sha256-1h0Y1IrTmqJAzZMdUnmU9fX9grMOpqcKQXhUSiROR6w=";
   };
 
-  vendorHash = "sha256-CvNs2nekggw840M3/D6nQhNkpPjnOKZ21GK0HsAequI=";
+  vendorHash = "sha256-mHFmMVRjFQQgbVcBxHYGc9KCXaYnjnycvWkelIlCOyE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
