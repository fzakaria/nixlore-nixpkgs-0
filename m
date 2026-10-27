From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dawarich: 1.16.0 -> 1.19.0
Date: Tue, 27 Oct 2026 10:48:43 +0000
Message-ID: <579621.patch.65374cd87ea2@nixpkgs.nixlore.dev>
In-Reply-To: <579621@nixpkgs.nixlore.dev>
References: <579621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579621/commits/65374cd87ea2b55cc9b63fdcb353eb856fc002d4
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../da/dawarich/0001-build-ffi-gem.diff       | 22 +++++-----
 pkgs/by-name/da/dawarich/gemset.nix           | 44 ++++++++++++++-----
 pkgs/by-name/da/dawarich/package.nix          |  6 +--
 pkgs/by-name/da/dawarich/sources.json         |  6 +--
 4 files changed, 49 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff b/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff
index c05bb7d61c4c..71507aa88243 100644
--- a/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff
+++ b/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff
@@ -1,18 +1,18 @@
 diff --git a/Gemfile.lock b/Gemfile.lock
-index d8d04266..75b34a35 100644
+index b8ab4ef..df40762 100644
 --- a/Gemfile.lock
 +++ b/Gemfile.lock
-@@ -194,12 +194,7 @@ GEM
-     faraday-net_http (3.4.2)
+@@ -208,12 +208,7 @@ GEM
+     faraday-net_http (3.4.4)
        net-http (~> 0.5)
      ffaker (2.25.0)
--    ffi (1.17.2-aarch64-linux-gnu)
--    ffi (1.17.2-arm-linux-gnu)
--    ffi (1.17.2-arm64-darwin)
--    ffi (1.17.2-x86-linux-gnu)
--    ffi (1.17.2-x86_64-darwin)
--    ffi (1.17.2-x86_64-linux-gnu)
-+    ffi (1.17.2)
+-    ffi (1.17.4-aarch64-linux-gnu)
+-    ffi (1.17.4-arm-linux-gnu)
+-    ffi (1.17.4-arm64-darwin)
+-    ffi (1.17.4-x86-linux-gnu)
+-    ffi (1.17.4-x86_64-darwin)
+-    ffi (1.17.4-x86_64-linux-gnu)
++    ffi (1.17.4)
      fit4ruby (3.13.0)
        bindata (~> 2.4.14)
-     flipper (1.4.1)
+     flipper (1.4.2)
diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index aad7d9b2338e..18cdb5e2099e 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -450,6 +450,16 @@
     };
     version = "3.1.22";
   };
+  benchmark = {
+    groups = [ "test" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0v1337j39w1z7x9zs4q7ag0nfv4vs4xlsjx2la0wpv8s6hig2pa6";
+      type = "gem";
+    };
+    version = "0.5.0";
+  };
   bigdecimal = {
     groups = [
       "default"
@@ -566,6 +576,16 @@
     };
     version = "3.40.0";
   };
+  cgi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fzqwshg1xzbdm97havskfp6wifsgbjii00dzba0y6bih4lk1jk1";
+      type = "gem";
+    };
+    version = "0.5.2";
+  };
   chartkick = {
     groups = [ "default" ];
     platforms = [ ];
@@ -657,10 +677,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15djj19ynz3sbw54fsf8n7y3sha8a333f2mgvjfwhr46jhcqg1ll";
+      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
       type = "gem";
     };
-    version = "1.0.7";
+    version = "1.0.8";
   };
   cronex = {
     dependencies = [
@@ -993,10 +1013,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nfmmnmqgbxci7dlca0qnwxn8j29yv7v8wm26m0f4l0kmcc13ynk";
+      sha256 = "1b8hgpci3wjm3rm41bzpasvsc5j253ljyg5rsajl62dkjk497pjw";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.5.0";
   };
   faraday-net_http = {
     dependencies = [ "net-http" ];
@@ -1028,10 +1048,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19kdyjg3kv7x0ad4xsd4swy5izsbb1vl1rpb6qqcqisr5s23awi9";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.17.2";
+    version = "1.17.4";
   };
   fit4ruby = {
     dependencies = [ "bindata" ];
@@ -1356,10 +1376,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k64mp59jlbqd5hyy46pf93s3yl1xdngfy8i8flq2hn5nhk91ybg";
+      sha256 = "1jgivknk82sbcsqxpr96c9iqmp2wkhqpf38w9bby3s927qf7rqwp";
       type = "gem";
     };
-    version = "1.17.0";
+    version = "1.17.2";
   };
   json-schema = {
     dependencies = [ "addressable" ];
@@ -1791,10 +1811,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1376v0gnz0b6ldzgahf7m5795jkgx793q0mqrv1k085105z2a4gm";
+      sha256 = "1drx92qdfpw5q0bljgjds63sajqlr2q13xys3h7qajjlisnd68bs";
       type = "gem";
     };
-    version = "3.17.6";
+    version = "3.17.7";
   };
   omniauth = {
     dependencies = [
@@ -2976,10 +2996,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "111r4xdcf6ihdnrs6wkfc6nqdzrjq0z69x9sf83r7ri6fffip796";
+      sha256 = "0ydcw4hn7q89v4yfbik0k0sh187ym0d01vinj2xzdrdpv87dih3d";
       type = "gem";
     };
-    version = "7.0.0";
+    version = "7.0.1";
   };
   securerandom = {
     groups = [
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index bb841683497d..3c780e447b58 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -7,7 +7,7 @@
   nixosTests,
   nodejs,
   npmHooks,
-  ruby_3_4,
+  ruby_4_0,
   stdenv,
   tailwindcss_3,
   gemset ? import ./gemset.nix,
@@ -20,7 +20,7 @@
   },
 }:
 let
-  ruby = ruby_3_4;
+  ruby = ruby_4_0;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dawarich";
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     postPatch = ''
       substituteInPlace ./Gemfile \
-        --replace-fail "ruby File.read('.ruby-version').strip" "ruby '>= 3.4.0'"
+        --replace-fail "ruby File.read('.ruby-version').strip" "ruby '>= 4.0.0'"
     '';
   };
 
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 6c23c52a12cf..13763e8ec1cb 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.16.0",
-  "hash": "sha256-2a1JnYhf7uizVcL7KkapAcPdyfefJxgjv6I/ALdxDkA=",
-  "npmHash": "sha256-Xe9FDNDJxx2Vt+ByXz8JX2cAPg+Y/sUeHeWePHEp0/0="
+  "version": "1.19.0",
+  "hash": "sha256-GMq7bJ6omzwcqrBstnR2Go3bhMkRZ2LFkOihOGYbNs8=",
+  "npmHash": "sha256-6UEB+hAHELI5c3Yqq1P/qCyw9Lv8QBGNX+PCnOBm7A8="
 }
