From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apfel-llm: 1.10.0 -> 1.18.0
Date: Sat, 19 Sep 2026 18:31:02 +0000
Message-ID: <565008.patch.27a90c1bb0b0@nixpkgs.nixlore.dev>
In-Reply-To: <565008@nixpkgs.nixlore.dev>
References: <565008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565008/commits/27a90c1bb0b09de32f39eee7f17a245ea34bb2d6
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfel-llm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
index 17fcd2c60a65..9db7713baad5 100644
--- a/pkgs/by-name/ap/apfel-llm/package.nix
+++ b/pkgs/by-name/ap/apfel-llm/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apfel-llm";
-  version = "1.10.0";
+  version = "1.18.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Building from source requires swift 6.3.0 while nixpkgs only has 5.10.1
   src = fetchurl {
     url = "https://github.com/Arthur-Ficial/apfel/releases/download/v${finalAttrs.version}/apfel-${finalAttrs.version}-arm64-macos.tar.gz";
-    hash = "sha256-0tNOw888GGKVNVHUaL3Pzbu/f0YAz0tMhhKKkdvNOzo=";
+    hash = "sha256-BzvK2uDdNbYhnNCFC0s2VEmESyRygaaS9FkpFYc5zWs=";
   };
 
   sourceRoot = ".";
