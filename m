From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-keeper: 0.35.6 -> 0.35.7
Date: Thu, 26 Nov 2026 17:07:49 +0000
Message-ID: <593720.patch.0d5a1e41c315@nixpkgs.nixlore.dev>
In-Reply-To: <593720@nixpkgs.nixlore.dev>
References: <593720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593720/commits/0d5a1e41c315c96fec1218ef1b1e4482a4bc9146
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/task-keeper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
index 4d4e57ccec45..343cb3f800eb 100644
--- a/pkgs/by-name/ta/task-keeper/package.nix
+++ b/pkgs/by-name/ta/task-keeper/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "task-keeper";
-  version = "0.35.6";
+  version = "0.35.7";
 
   src = fetchFromGitHub {
     owner = "linux-china";
     repo = "task-keeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UinCtntCgKUeMfumgN+D2kEBGnYUqrRvJzASSau9cKA=";
+    hash = "sha256-bXKjduP7i0fBp0+Znxm9mn7vqJWlyMeeWd5XjMwkqS4=";
   };
 
   env = {
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  cargoHash = "sha256-Cii5zW7U7dQmKvZp5zjEvWAc60XdDCMRRIRcwvx728E=";
+  cargoHash = "sha256-s0Q1IOHITUAS3ZFvBVROMA9KeGF9YE3UiODt1Kar1HA=";
 
   # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
   doCheck = false;
