From: "c6rg0" <gdrozbik08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxing: 3.5.3 -> 3.5.4
Date: Sun, 07 Dec 2025 20:20:49 +0000
Message-ID: <468772.patch.6d93091bebc2@nixpkgs.nixlore.dev>
In-Reply-To: <468772@nixpkgs.nixlore.dev>
References: <468772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468772/commits/6d93091bebc2243001079de494a22b069f4a6581
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
index 1c0a556bbe8a..937bf41036f3 100644
--- a/pkgs/by-name/zx/zxing/package.nix
+++ b/pkgs/by-name/zx/zxing/package.nix
@@ -6,17 +6,17 @@
 }:
 
 let
-  version = "3.5.3";
+  version = "3.5.4";
 
   # Maven builds are hard to get right
   core_jar = fetchurl {
     url = "https://repo1.maven.org/maven2/com/google/zxing/core/${version}/core-${version}.jar";
-    hash = "sha256-jYBkwWNv2u9xid2QVcfVmVColAoS8ik5VkRuw8EJ/YI=";
+    hash = "sha256-cd5diTQbX89d2J2n9E6E2CXQ4ITN8+x3yaviaw8M6xM=";
   };
 
   javase_jar = fetchurl {
     url = "https://repo1.maven.org/maven2/com/google/zxing/javase/${version}/javase-${version}.jar";
-    hash = "sha256-1leVt4nvrIohVssqS2SNIOWL/gNhMWW7Xc5ocOzveY4=";
+    hash = "sha256-GWaDH0c9cv93IFeEGasRP2QXqXI0oXENK8zGUPWuDBI=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
