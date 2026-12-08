From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rubyPackages.solargraph: 0.57.0 -> 0.59.2
Date: Tue, 08 Dec 2026 01:22:46 +0000
Message-ID: <599041.patch.093ab2129116@nixpkgs.nixlore.dev>
In-Reply-To: <599041@nixpkgs.nixlore.dev>
References: <599041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599041/commits/093ab2129116224f60a057ad6b4de14f9fbff5a7
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Opus 5.5
---
 pkgs/top-level/ruby-packages.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 682d57890136..10f1b4fb7f0f 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3201,6 +3201,16 @@
     };
     version = "1.7.4";
   };
+  open3 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lirpxrqk2bw02m3p4g8r50h37qkr0ssmh9q2hh52qsj2chpsbcf";
+      type = "gem";
+    };
+    version = "0.2.1";
+  };
   openssl = {
     groups = [ "default" ];
     platforms = [ ];
@@ -3786,15 +3796,18 @@
     version = "7.1.2";
   };
   rbs = {
-    dependencies = [ "logger" ];
+    dependencies = [
+      "logger"
+      "tsort"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1c0r26dhdr4jiklc0g7wjmr5q56dp7hwcfa8z75khkp8mrhazfpa";
+      sha256 = "1s2wgrmzqz82lchpjbigliy80si0mbq3162j7cda2cdvwi5pqzdi";
       type = "gem";
     };
-    version = "3.9.5";
+    version = "3.10.4";
   };
   rchardet = {
     groups = [ "default" ];
@@ -4556,6 +4569,7 @@
   };
   solargraph = {
     dependencies = [
+      "ast"
       "backport"
       "benchmark"
       "diff-lcs"
@@ -4564,6 +4578,7 @@
       "kramdown-parser-gfm"
       "logger"
       "observer"
+      "open3"
       "ostruct"
       "parser"
       "prism"
@@ -4580,10 +4595,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k52l72bv513sgzpc88shh2xfcns3z7kv8m71r1n7fjajzna18w7";
+      sha256 = "0z20lz4y794x7xd5ih32w811sarvq50c77vkcf1fxajc95n14wg7";
       type = "gem";
     };
-    version = "0.57.0";
+    version = "0.59.2";
   };
   sqlite3 = {
     dependencies = [ "mini_portile2" ];
