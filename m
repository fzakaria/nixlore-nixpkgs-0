From: "maxicode2" <65052855+maxicode2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applesauce: 0.5.21 -> 0.5.30
Date: Sun, 27 Sep 2026 20:51:11 +0000
Message-ID: <567641.patch.b0f8a53c6ac7@nixpkgs.nixlore.dev>
In-Reply-To: <567641@nixpkgs.nixlore.dev>
References: <567641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567641/commits/b0f8a53c6ac7c0fbf3da6043f49a930645d86b32
X-GitHub-Login: maxicode2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Dr-Emann/applesauce/releases/tag/applesauce-cli-v0.5.30
---
 pkgs/by-name/ap/applesauce/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
index 00d0c49e8752..befea3fe4e15 100644
--- a/pkgs/by-name/ap/applesauce/package.nix
+++ b/pkgs/by-name/ap/applesauce/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "applesauce";
-  version = "0.5.21";
+  version = "0.5.30";
 
   src = fetchFromGitHub {
     owner = "Dr-Emann";
     repo = "applesauce";
     tag = "applesauce-cli-v${finalAttrs.version}";
-    hash = "sha256-Dd1gfjtg1kEXyDakIoAkbu+iiRafykPO39z7tMJylkM=";
+    hash = "sha256-YDgRDVy5/x8ccJtV3v3YKqAQJVP7vMgNY5n5uFGJR2I=";
   };
 
-  cargoHash = "sha256-fx/D5Bt5YKySJXZRBHlJlAiFWu5++JXgHK1jSKvWEiA=";
+  cargoHash = "sha256-hpcPoNLQya4ufXbkbxzm1T3aUXyk1jdAiTrxKtfbQx8=";
 
   meta = {
     description = "Transparent compression for Apple File System Compression (AFSC)";
