From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pdk: 3.3.0 -> 3.4.0
Date: Sat, 02 Aug 2025 11:08:21 +0000
Message-ID: <430345.patch.2afa2bc6333a@nixpkgs.nixlore.dev>
In-Reply-To: <430345@nixpkgs.nixlore.dev>
References: <430345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430345/commits/2afa2bc6333a6ba9c9bd0decbe39bd39ab289a46
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/puppetlabs/pdk/compare/v3.3.0...v3.4.0
Release: https://github.com/puppetlabs/pdk/releases/tag/v3.4.0
---
 pkgs/by-name/pd/pdk/Gemfile.lock | 10 +++++-----
 pkgs/by-name/pd/pdk/gemset.nix   | 16 ++++++++--------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pd/pdk/Gemfile.lock b/pkgs/by-name/pd/pdk/Gemfile.lock
index c34293761fb2..0c94599445ee 100644
--- a/pkgs/by-name/pd/pdk/Gemfile.lock
+++ b/pkgs/by-name/pd/pdk/Gemfile.lock
@@ -7,13 +7,13 @@ GEM
       logger (~> 1.5)
     cri (2.15.12)
     deep_merge (1.2.2)
-    diff-lcs (1.5.1)
-    ffi (1.17.0)
+    diff-lcs (1.6.2)
+    ffi (1.17.2)
     hitimes (2.0.0)
     json-schema (4.3.1)
       addressable (>= 2.8)
     json_pure (2.6.3)
-    logger (1.6.1)
+    logger (1.7.0)
     minitar (0.12.1)
     pastel (0.8.0)
       tty-color (~> 0.5)
@@ -34,7 +34,7 @@ GEM
       tty-prompt (~> 0.23)
       tty-spinner (~> 0.9)
       tty-which (~> 0.5)
-    public_suffix (6.0.1)
+    public_suffix (6.0.2)
     puppet-modulebuilder (1.1.0)
       minitar (~> 0.9)
       pathspec (>= 0.2.1, < 3.0.0)
@@ -60,4 +60,4 @@ DEPENDENCIES
   pdk (= 3.3.0)
 
 BUNDLED WITH
-   2.5.16
+   2.6.9
diff --git a/pkgs/by-name/pd/pdk/gemset.nix b/pkgs/by-name/pd/pdk/gemset.nix
index 8d53eaed9c38..90aef1568ff3 100644
--- a/pkgs/by-name/pd/pdk/gemset.nix
+++ b/pkgs/by-name/pd/pdk/gemset.nix
@@ -46,20 +46,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1znxccz83m4xgpd239nyqxlifdb7m8rlfayk6s259186nkgj6ci7";
+      sha256 = "0qlrj2qyysc9avzlr4zs1py3x684hqm61n4czrsk1pyllz5x5q4s";
       type = "gem";
     };
-    version = "1.5.1";
+    version = "1.6.2";
   };
   ffi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07139870npj59jnl8vmk39ja3gdk3fb5z9vc0lf32y2h891hwqsi";
+      sha256 = "19kdyjg3kv7x0ad4xsd4swy5izsbb1vl1rpb6qqcqisr5s23awi9";
       type = "gem";
     };
-    version = "1.17.0";
+    version = "1.17.2";
   };
   hitimes = {
     groups = [ "default" ];
@@ -97,10 +97,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
       type = "gem";
     };
-    version = "1.6.1";
+    version = "1.7.0";
   };
   minitar = {
     groups = [ "default" ];
@@ -164,10 +164,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
+      sha256 = "1543ap9w3ydhx39ljcd675cdz9cr948x9mp00ab8qvq6118wv9xz";
       type = "gem";
     };
-    version = "6.0.1";
+    version = "6.0.2";
   };
   puppet-modulebuilder = {
     dependencies = [
