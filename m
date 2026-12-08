From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.20.0 -> 0.20.2
Date: Tue, 08 Dec 2026 12:04:44 +0000
Message-ID: <599212.patch.a1570e5f9ce3@nixpkgs.nixlore.dev>
In-Reply-To: <599212@nixpkgs.nixlore.dev>
References: <599212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599212/commits/a1570e5f9ce3516f35eae53b5113db2a4e8b41a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index cba2fb613b8f..c3ae368e33ff 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.20.0";
+  version = "0.20.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RwDGdPoYWd21BT695tMetTdcFWNi1UURVsQzaNvMu2Q=";
+    hash = "sha256-7p+rjdaYCbFaKX9zjX0v2bADI3A0bHiCFmqcgbcUuwo=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-hVNAZdg8CiACah7oMiP5OKad+7WF3jG5TWoy3gkmDSI=";
+  npmDepsHash = "sha256-ZZEQ9x2dNnLB6rxI6Depx+kGYjVYNgzxnTUzb9R1Q7w=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
