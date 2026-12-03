From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: build against llvm_22
Date: Thu, 03 Dec 2026 07:50:27 +0000
Message-ID: <596944.patch.1dc7846ebcc1@nixpkgs.nixlore.dev>
In-Reply-To: <596944@nixpkgs.nixlore.dev>
References: <596944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596944/commits/1dc7846ebcc152368578d12ac9547b120d3460aa
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 823320bcddd3..0a349d40c9f8 100644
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
