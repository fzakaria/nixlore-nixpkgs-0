From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust_1_100: 1.100.0 -> 1.100.1
Date: Sat, 28 Nov 2026 15:04:57 +0000
Message-ID: <594601.patch.57a7186ee3b1@nixpkgs.nixlore.dev>
In-Reply-To: <594601@nixpkgs.nixlore.dev>
References: <594601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594601/commits/57a7186ee3b104d388164e8d993b6645b9685498
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.rust-lang.org/releases/1.100.1
changelog: https://github.com/rust-lang/rust/releases/tag/1.100.1
diff: https://github.com/rust-lang/rust/compare/1.100.0...1.100.1
(cherry picked from commit 90fcc98f209dfeaaa598e945beb07f767fb5a383)
---
 pkgs/development/compilers/rust/1_100.nix | 40 +++++++++++------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_100.nix b/pkgs/development/compilers/rust/1_100.nix
index 35cd79e27314..8f226741fda3 100644
--- a/pkgs/development/compilers/rust/1_100.nix
+++ b/pkgs/development/compilers/rust/1_100.nix
@@ -50,8 +50,8 @@ let
 in
 import ./default.nix
   {
-    rustcVersion = "1.100.0";
-    rustcSha256 = "sha256-6JBFSFYxFwQ8JKZ8SWcRm3ye0wSCGYgoPnaBEizuyYs=";
+    rustcVersion = "1.100.1";
+    rustcSha256 = "sha256-Z6blGbF3tfYss2haIAUn/A/Ghd9AozyiAX8Uuv1r9xA=";
 
     llvmSharedForBuild = llvmSharedFor pkgsBuildBuild;
     llvmSharedForHost = llvmSharedFor pkgsBuildHost;
@@ -66,27 +66,27 @@ import ./default.nix
     # Note: the version MUST be the same version that we are building. Upstream
     # ensures that each released compiler can compile itself:
     # https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438244363
-    bootstrapVersion = "1.100.0";
+    bootstrapVersion = "1.100.1";
 
     # fetch hashes by running `print-hashes.sh ${bootstrapVersion}`
     bootstrapHashes = {
-      i686-unknown-linux-gnu = "87450cc8bcf2ff0943c8b4193439900b117793f1c59a5a341e576845bb7ecb2d";
-      x86_64-unknown-linux-gnu = "5fb0a7fff979867975f375e23687d265254ffc4129325351bb611c209519cd0b";
-      x86_64-unknown-linux-musl = "4c047fb70e394d0bac1fc7c009dc55261e5add6bf5928434ee64cd096f7a951e";
-      arm-unknown-linux-gnueabihf = "f26f1c2b048657c1713541cd36c61e91e6a64223985acc3aee52e06ac8333827";
-      armv7-unknown-linux-gnueabihf = "c010d536ee8302593a82e52dc53153e62bf9b7eae0025e4f9bd0b57754d4608d";
-      aarch64-unknown-linux-gnu = "95dabd6b3a6c7114646e067a36f512cbbf03eb09bec8b0dbef454aa2c721c364";
-      aarch64-unknown-linux-musl = "62d8efe59297d0620a585035630525e985015b0d14eb8ec71f567abd2d0b0da8";
-      x86_64-apple-darwin = "9ff5711ddd7df2e535094406c12e4244cb2aa90c65ddc260467d1d3c51b36e80";
-      aarch64-apple-darwin = "bff12b7c3f257e2b0ed6f3f22b6345ef8462762680b26b5ae0cd8e1ed4c1c135";
-      powerpc64-unknown-linux-gnu = "13016ff6b67a08147487ad5242d44c02ee5d26c174c812a88f738ab542d99da1";
-      powerpc64le-unknown-linux-gnu = "f85f8c81b96dc6f7233ceb20dea9bf4524d4d1bb5581bafd629bb8c5a8cfa394";
-      powerpc64le-unknown-linux-musl = "b7b4b1c7527b032c2d47a68103400e8e9614d1c5c3c60dbdc6fd0c3e923f136f";
-      riscv64gc-unknown-linux-gnu = "a5028462bb94c90840eb99de7181a28975cbd91e17eed0b59ef653d1285bf829";
-      s390x-unknown-linux-gnu = "6239074f93eb762b3ea9030d79798a6ae0a7d8b35ed4033d4b78db5808c8b12d";
-      loongarch64-unknown-linux-gnu = "24d446eb4e5706770cfaa64786007325136c872d27b858c16a942ddd1e096bc5";
-      loongarch64-unknown-linux-musl = "244c805612e5277e65d66141ff664188bef3a5d552836eb984ce91ed7123ded3";
-      x86_64-unknown-freebsd = "496d5cbace80e2f9f72568950aa908045d4d9fd9349c570ac2e5352f891012d9";
+      i686-unknown-linux-gnu = "1b27023e907f08ffb6730f2628141afd433322dd53c52f2f2fddfc5681f04e4f";
+      x86_64-unknown-linux-gnu = "0b9af2dbe8d25733adcaac2da452fbe3e43cf4300255102d20d4d1c2e386935d";
+      x86_64-unknown-linux-musl = "6eaa7d05e600627ee1e8aadb219cd5ce05340a20ad2b94ebf0b2a8f6a92e6090";
+      arm-unknown-linux-gnueabihf = "ea548e10c11b5086b65f496c8875d2b29fb6265b3ce468be5c3cd2c7f56f852a";
+      armv7-unknown-linux-gnueabihf = "52c9e9c91d055f386cff27fb86880d0954afbc8144d1ab051207dadfbd8b875c";
+      aarch64-unknown-linux-gnu = "f86f656ac30e656a306e3af48b8333fe9e9616454301714358c05a91dfd2754e";
+      aarch64-unknown-linux-musl = "7eb70befcbc1d16043f2739980fd11e7f374283f3040e151bbfdb7d8e3ce1091";
+      x86_64-apple-darwin = "ff43997697fd874b04bdf0fc07eeaeb849da8f311a09801a5e40a97080b1585b";
+      aarch64-apple-darwin = "260b1c6e421cfb932227fad97cf3a0556c8ab85517aa1ac574e7489487c238f9";
+      powerpc64-unknown-linux-gnu = "29ea8eb1cee305262972d43bd9b1b5a7220e9ae118a49fad9c07a60d9af7fa2f";
+      powerpc64le-unknown-linux-gnu = "3622e07b266351bb7116146d5939473d2cddb04dbc25c25a63798cf841df9139";
+      powerpc64le-unknown-linux-musl = "945c8585c405d2d0d1b4c75bdb8724a3fd8db00dfe1a6edfd7965d4d81f68171";
+      riscv64gc-unknown-linux-gnu = "2cd24bfa2d1c5b7f608576131c343bcffa7abce1831d8ce426076501f3df62f1";
+      s390x-unknown-linux-gnu = "0c2ac944ff8522eb14dd80cd63432d59d38b8227b8879315dd35d9882b685549";
+      loongarch64-unknown-linux-gnu = "65905768192e74d8713e3e600a6899e904a4e76b5a5065f8239480e32672fb46";
+      loongarch64-unknown-linux-musl = "7c8e0099347440275fe5ef290212be8815cfaaf706379bbd1aba0ca4e1323215";
+      x86_64-unknown-freebsd = "64b4de8f44117ec23a15bb1760d4e50d6cb26dbe4d99d61d3315a268e8da8718";
     };
 
     selectRustPackage = pkgs: pkgs.rust_1_100;
