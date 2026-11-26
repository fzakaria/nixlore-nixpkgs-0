From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.11 -> 6.5.12
Date: Thu, 26 Nov 2026 06:22:55 +0000
Message-ID: <593455.patch.defb430f9032@nixpkgs.nixlore.dev>
In-Reply-To: <593455@nixpkgs.nixlore.dev>
References: <593455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593455/commits/defb430f9032df68e592b444f41324bb34db48d7
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |  2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 35 ++++++++--------
 pkgs/by-name/me/metasploit/gemset.nix   | 54 ++++++++++++-------------
 pkgs/by-name/me/metasploit/package.nix  |  4 +-
 4 files changed, 49 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index 0215308c0e97..6c73670512bf 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.11"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.12"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index 64fd5f91bd01..f965b39b584c 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: 5eb06b8ddb15ad98b7f52e1eb31b3c052314ffb0
-  ref: refs/tags/6.5.11
+  revision: 65e386b4f3c7fe8c6f6892309dcd29c79cb8206b
+  ref: refs/tags/6.5.12
   specs:
-    metasploit-framework (6.5.11)
+    metasploit-framework (6.5.12)
       aarch64
       abbrev
       actionpack (~> 8.1.4.1)
@@ -51,7 +51,7 @@ GIT
       metasploit-model
       metasploit-payloads (= 2.0.257)
       metasploit_data_models (>= 6.0.15)
-      metasploit_payloads-mettle (= 1.0.48)
+      metasploit_payloads-mettle (= 1.0.49)
       mqtt
       msgpack
       mutex_m
@@ -129,7 +129,7 @@ GIT
 GEM
   remote: https://rubygems.org/
   specs:
-    Ascii85 (2.0.1)
+    Ascii85 (2.0.2)
     aarch64 (3.0.0)
     abbrev (0.1.2)
     actionpack (8.1.4.1)
@@ -167,14 +167,14 @@ GEM
       securerandom (>= 0.3)
       tzinfo (~> 2.0, >= 2.0.5)
       uri (>= 0.13.1)
-    addressable (2.9.2)
+    addressable (2.10.0)
       public_suffix (>= 2.0.2, < 8.0)
     afm (1.0.1)
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
     aws-eventstream (1.4.1)
-    aws-partitions (1.1310.0)
-    aws-sdk-core (3.271.1)
+    aws-partitions (1.1312.0)
+    aws-sdk-core (3.272.0)
       aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
@@ -195,7 +195,7 @@ GEM
     aws-sdk-kms (1.145.0)
       aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.245.1)
+    aws-sdk-s3 (1.245.2)
       aws-sdk-core (~> 3, >= 3.269.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
@@ -212,7 +212,10 @@ GEM
     bindata (2.4.15)
     bootsnap (1.26.2)
       msgpack (~> 1.5)
-    bson (5.2.0)
+    bson (5.2.1)
+      base64
+      bigdecimal
+      ostruct
     builder (3.3.0)
     chunky_png (1.4.0)
     concurrent-ruby (1.3.8)
@@ -290,7 +293,7 @@ GEM
     jmespath (1.6.2)
     jsobfu (0.4.2)
       rkelly-remix
-    json (3.1.0)
+    json (3.2.0)
     json_schemer (2.5.0)
       bigdecimal
       hana (~> 1.3)
@@ -346,7 +349,7 @@ GEM
       railties (>= 7.0, < 9.0)
       recog
       webrick
-    metasploit_payloads-mettle (1.0.48)
+    metasploit_payloads-mettle (1.0.49)
     mime-types (3.7.0)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
@@ -372,11 +375,11 @@ GEM
       ostruct
     net-protocol (0.4.0)
       timeout
-    net-sftp (4.1.1)
+    net-sftp (4.2.0)
       net-ssh (>= 5.0.0, < 9.0.0)
     net-smtp (0.5.2)
       net-protocol
-    net-ssh (8.1.2)
+    net-ssh (8.2.0)
       logger
       openssl (>= 3.2.0)
     netrc (0.11.0)
@@ -415,7 +418,7 @@ GEM
     prettyprint (0.2.1)
     prism (2.1.0)
     public_suffix (7.0.5)
-    puma (8.1.2)
+    puma (8.1.3)
       nio4r (~> 2.0)
     racc (1.8.1)
     rack (3.2.9)
@@ -588,7 +591,7 @@ GEM
     websocket-driver (0.9.0)
       base64
       websocket-extensions (>= 0.2.0)
-    websocket-extensions (0.2.0)
+    websocket-extensions (0.3.0)
     win32api (0.1.0)
     windows_error (0.1.6)
     winrm (2.4.2)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index 850611244978..6ccb42ac07c8 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -74,10 +74,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.2";
+    version = "2.10.0";
   };
   afm = {
     groups = [ "default" ];
@@ -104,10 +104,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nmyxpngg5rycyryhq9l9hapz1y3iqyflskyksxkqm0832a5vjqm";
+      sha256 = "1q9nyglg36p8g45dn4bxj4982hf7b23pfn5dppj2ibx0fhfi1qxk";
       type = "gem";
     };
-    version = "2.0.1";
+    version = "2.0.2";
   };
   aws-eventstream = {
     groups = [ "default" ];
@@ -124,20 +124,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xp3x151zrjr1gz8m5x0i91gh5wsfkwm8byhalyq1i1yaqjsb5wg";
+      sha256 = "1yn1xmsy0gci5cymp9ia7i7sh2gw2hx9msfv0s7pmqv3a3xzsiq8";
       type = "gem";
     };
-    version = "1.1310.0";
+    version = "1.1312.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0j4w10m02yd8sar72pw78p5ndp3v7q32h3sqzr5s8k9pxc96c07f";
+      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
       type = "gem";
     };
-    version = "3.271.1";
+    version = "3.272.0";
   };
   aws-sdk-ec2 = {
     groups = [ "default" ];
@@ -184,10 +184,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fpqv9g3xjpgi2zx35nm8p1s7jc5hr6a8qraya5wxcpzmxwcws7n";
+      sha256 = "0ymd9wa19ss5x8n29id6vhar50vacj1yfj1vdy68qwk9v6jxj0nz";
       type = "gem";
     };
-    version = "1.245.1";
+    version = "1.245.2";
   };
   aws-sdk-ssm = {
     groups = [ "default" ];
@@ -284,10 +284,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0216p1mw6p26hdgk13hxfa36jn451y4rllfc642yi8fglglc2s64";
+      sha256 = "131vs7j2bw6milyi89g1jii7xsb15l8l68rx8xqz08dri8pq5vvw";
       type = "gem";
     };
-    version = "5.2.0";
+    version = "5.2.1";
   };
   builder = {
     groups = [ "default" ];
@@ -744,10 +744,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
+      sha256 = "11zc9b3nipvyw7p5fysfzhxcizl5knrvcw9imfbb5zz6kqm24kja";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "3.2.0";
   };
   json_schemer = {
     groups = [ "default" ];
@@ -834,12 +834,12 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "5eb06b8ddb15ad98b7f52e1eb31b3c052314ffb0";
-      sha256 = "0v5y5zdwg6g15qiwfbn5m8hkx376vrm44jfswiz639vqy1nsm4b3";
+      rev = "65e386b4f3c7fe8c6f6892309dcd29c79cb8206b";
+      sha256 = "1wycgr3j9rkhpmzvlrkwpcmimxl5d4awc4b7drpnn5gja0d1mb8a";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.11";
+    version = "6.5.12";
   };
   metasploit-model = {
     groups = [ "default" ];
@@ -876,10 +876,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0s83sgkynzc3hn4r66mw8f8cc67z9rmg86byyn6567ar78r40h1k";
+      sha256 = "049iha4rx8z891ic744bk49qlip74nbx2scqshy4jq3hmr8y6mp1";
       type = "gem";
     };
-    version = "1.0.48";
+    version = "1.0.49";
   };
   mime-types = {
     groups = [ "default" ];
@@ -1016,10 +1016,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ws59sq6k8fd1phngf9m7615bv010b5i8vsp7fa54d9ykvjij86w";
+      sha256 = "0ympcx2kaixpn88p5di7nww5ckxhixz5jp3k9sw8q2dxh7p9wjg0";
       type = "gem";
     };
-    version = "4.1.1";
+    version = "4.2.0";
   };
   net-smtp = {
     groups = [ "default" ];
@@ -1036,10 +1036,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13kp4bp2plxsayya3xpycah0p7imgxd36sr2nvdbidbhp9d29kkq";
+      sha256 = "1hriv9zajbykj9frldqhwzgrwxkqy7ihiiw0142x19q7n14mxjww";
       type = "gem";
     };
-    version = "8.1.2";
+    version = "8.2.0";
   };
   netrc = {
     groups = [ "default" ];
@@ -1270,10 +1270,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p7fdhxg6kgxgnn389dw12z3xm5m74wp06yimdg1gl54r4s9lv9s";
+      sha256 = "1a63p02hgv785rkvkvhrcy244wdyx93i8nssy8z8l3zjn8gy2bd1";
       type = "gem";
     };
-    version = "8.1.2";
+    version = "8.1.3";
   };
   racc = {
     groups = [ "default" ];
@@ -1980,10 +1980,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12g5j493rhr7rr050l9jybmsimnz6vdnikm5my7dr2mahzvd1c3g";
+      sha256 = "0lh79xskkg4bhi4mmlw154darg8am7k9wzp6cjsr90i1g6ysm4hl";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.3.0";
   };
   win32api = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index d37eb43c0b49..140606deb759 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.11";
+  version = "6.5.12";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-Y5GqbfB4p2F+5NpJQmre5ow+IarFLscjLuGZx9svvmw=";
+    hash = "sha256-Cq0aGlDyFWtvbmcRxhVphfYaK7t8Zrp/vXDmJEd+zPM=";
   };
 
   __structuredAttrs = true;
