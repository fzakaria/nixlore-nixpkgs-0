From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: build against llvm_22
Date: Fri, 04 Dec 2026 23:47:19 +0000
Message-ID: <597722.patch.307380e9eb3b@nixpkgs.nixlore.dev>
In-Reply-To: <597722@nixpkgs.nixlore.dev>
References: <597722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597722/commits/307380e9eb3b718fa3cf49ddf9e2d0462d6416be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dc7846ebcc152368578d12ac9547b120d3460aa)
---
 pkgs/by-name/rp/rpcs3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 2bdbafbab5af..b8e8a905b1a9 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -21,7 +21,7 @@
   python3,
   pugixml,
   protobuf_33,
-  llvm,
+  llvm_22,
   cubeb,
   opencv,
   enableDiscordRpc ? false,
@@ -135,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     pugixml
     sdl3
     protobuf_33
-    llvm
+    llvm_22
     libsm
     opencv.cxxdev
     cubeb
