From: "Dawoox" <git@dawoox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocities: 0.2.1 -> 0.3.0
Date: Thu, 29 Oct 2026 00:38:49 +0000
Message-ID: <580313.patch.1de6359daf8c@nixpkgs.nixlore.dev>
In-Reply-To: <580313@nixpkgs.nixlore.dev>
References: <580313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580313/commits/1de6359daf8cfc3583142aff1011b5d900c399e2
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocities/Gemfile.lock | 26 +++++++++++++++++++++++---
 pkgs/by-name/ne/neocities/gemset.nix   | 12 ++++++------
 2 files changed, 29 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ne/neocities/Gemfile.lock b/pkgs/by-name/ne/neocities/Gemfile.lock
index 855b29cd5ed3..0b78a7f7f80d 100644
--- a/pkgs/by-name/ne/neocities/Gemfile.lock
+++ b/pkgs/by-name/ne/neocities/Gemfile.lock
@@ -3,8 +3,18 @@ GEM
   specs:
     addressable (2.9.0)
       public_suffix (>= 2.0.2, < 8.0)
-    domain_name (0.6.20260902)
+    domain_name (0.7.20261007)
     ffi (1.17.4)
+    ffi (1.17.4-aarch64-linux-gnu)
+    ffi (1.17.4-aarch64-linux-musl)
+    ffi (1.17.4-arm-linux-gnu)
+    ffi (1.17.4-arm-linux-musl)
+    ffi (1.17.4-arm64-darwin)
+    ffi (1.17.4-x86-linux-gnu)
+    ffi (1.17.4-x86-linux-musl)
+    ffi (1.17.4-x86_64-darwin)
+    ffi (1.17.4-x86_64-linux-gnu)
+    ffi (1.17.4-x86_64-linux-musl)
     ffi-compiler (1.4.2)
       ffi (>= 1.15.5)
       rake
@@ -16,12 +26,12 @@ GEM
     http-cookie (1.1.0)
       domain_name (~> 0.5)
     http-form_data (2.3.0)
-    json (3.0.2)
+    json (3.1.0)
     llhttp-ffi (0.5.1)
       ffi-compiler (~> 1.0)
       rake (~> 13.0)
     mutex_m (0.3.0)
-    neocities (0.2.1)
+    neocities (0.3.0)
       http (~> 5.3, >= 5.3.1)
       http-cookie (~> 1.0, < 1.1.1)
       openssl (~> 3.3, >= 3.3.1)
@@ -62,7 +72,17 @@ GEM
     wisper (2.0.1)
 
 PLATFORMS
+  aarch64-linux-gnu
+  aarch64-linux-musl
+  arm-linux-gnu
+  arm-linux-musl
+  arm64-darwin
   ruby
+  x86-linux-gnu
+  x86-linux-musl
+  x86_64-darwin
+  x86_64-linux-gnu
+  x86_64-linux-musl
 
 DEPENDENCIES
   mutex_m (~> 0.3.0)
diff --git a/pkgs/by-name/ne/neocities/gemset.nix b/pkgs/by-name/ne/neocities/gemset.nix
index 3dcbbc99779c..d6edf98c7753 100644
--- a/pkgs/by-name/ne/neocities/gemset.nix
+++ b/pkgs/by-name/ne/neocities/gemset.nix
@@ -15,10 +15,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hm08nyab376ix98d2mb6ka47q9qzzg4ylzn0bn8bp3p1a77zb2g";
+      sha256 = "0724q26k3q2wswg1mwwxhfl1zfgx7363ml1knj8ykgbxhfmwcxh9";
       type = "gem";
     };
-    version = "0.6.20260902";
+    version = "0.7.20261007";
   };
   ffi = {
     groups = [ "default" ];
@@ -86,10 +86,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pqrpn0wkxvhcrwm4i0z9ailjj7if45zkkih0hij2k1q25xpwvcf";
+      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.1.0";
   };
   llhttp-ffi = {
     dependencies = [
@@ -130,10 +130,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w1q5a1njb86mnxc8yla093qmz9kpjacrwgiv3nlk4f980i94gj9";
+      sha256 = "0fqsrfmcyfq3c92awb507rgczqvdg2m3akbgkxgdpzrmws2aglvn";
       type = "gem";
     };
-    version = "0.2.1";
+    version = "0.3.0";
   };
   openssl = {
     groups = [ "default" ];
