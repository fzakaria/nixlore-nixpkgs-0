From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faas-cli: 0.18.12 -> 0.18.18
Date: Sat, 05 Sep 2026 00:22:51 +0000
Message-ID: <560053.patch.2f519fb81f3d@nixpkgs.nixlore.dev>
In-Reply-To: <560053@nixpkgs.nixlore.dev>
References: <560053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560053/commits/2f519fb81f3d6a28ad5f3a75d3aa0f6d964ad697
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faas-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faas-cli/package.nix b/pkgs/by-name/fa/faas-cli/package.nix
index 37592ba39503..3dc2d44af1a7 100644
--- a/pkgs/by-name/fa/faas-cli/package.nix
+++ b/pkgs/by-name/fa/faas-cli/package.nix
@@ -23,7 +23,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "faas-cli";
-  version = "0.18.12";
+  version = "0.18.18";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
     owner = "openfaas";
     repo = "faas-cli";
     tag = finalAttrs.version;
-    hash = "sha256-I7P30c7rEVqemgUu/1AtM6jq2f4KB8xyDpjGBMvkLRU=";
+    hash = "sha256-LkQ5d1TyujNgG2l/LNsScMThWzFRUJR0wGkwmVI9c6U=";
   };
 
   vendorHash = null;
