From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 1.17.0 -> 1.19.1
Date: Sun, 13 Sep 2026 12:06:21 +0000
Message-ID: <562867.patch.3efbd01b973e@nixpkgs.nixlore.dev>
In-Reply-To: <562867@nixpkgs.nixlore.dev>
References: <562867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562867/commits/3efbd01b973e9511e4e22f5b0c0267dc4a07f472
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index e129ff110d5b..b4eb9a5fcdf3 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "1.17.0";
+  version = "1.19.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3kZ06n+m+09Wj4/KpdMvAxQA4fXx5Q03cL663+EVKo=";
+    hash = "sha256-iEJ4tycN/WBuFBYe6QRXuNewC4bknfQ4yqt8vlaWu7k=";
   };
 
-  cargoHash = "sha256-aqEZEUfOPjNqBTuHok4eYpcY3ltzBuByi8nAlRR6MSU=";
+  cargoHash = "sha256-EqoHxnkIq6PE1FoXxN9wrsZKMe4iWB/YPTlSZKo1sf0=";
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
