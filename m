From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truehdd: 0.5.1 -> 0.5.3
Date: Mon, 10 Aug 2026 10:09:51 +0000
Message-ID: <551081.patch.2709c014f52b@nixpkgs.nixlore.dev>
In-Reply-To: <551081@nixpkgs.nixlore.dev>
References: <551081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551081/commits/2709c014f52b191d7495c11eb07c6a41f15f13a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/truehdd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/truehdd/package.nix b/pkgs/by-name/tr/truehdd/package.nix
index 1f017ed15d29..90b27c68710a 100644
--- a/pkgs/by-name/tr/truehdd/package.nix
+++ b/pkgs/by-name/tr/truehdd/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "truehdd";
-  version = "0.5.1";
+  version = "0.5.3";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "truehdd";
     repo = "truehdd";
     tag = finalAttrs.version;
-    hash = "sha256-y4x27lmAh0OyIksIqmKG7mTIjzf7TzPlzNaeVrTtB08=";
+    hash = "sha256-paVH6NmPvRHozxDRO4zy+YOjfZQSidlqbd5hZZWwKF8=";
   };
 
-  cargoHash = "sha256-uVVcPVGgUM/V9CFS/axUSWRt9vOTD/3O2SAENmzVukM=";
+  cargoHash = "sha256-cuzaDTfZ6u6V3FUY913lyB4zy5GsNBam43mrnz3x6MI=";
 
   env.VERGEN_GIT_DESCRIBE = finalAttrs.version;
 
