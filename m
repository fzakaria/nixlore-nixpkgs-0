From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.12 -> 6.5.13
Date: Thu, 03 Dec 2026 00:08:03 +0000
Message-ID: <596860.patch.ad7feaa68d9a@nixpkgs.nixlore.dev>
In-Reply-To: <596860@nixpkgs.nixlore.dev>
References: <596860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596860/commits/ad7feaa68d9a3345815d4a7a39e6ebd707b34101
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |  2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 36 +++++++-------
 pkgs/by-name/me/metasploit/gemset.nix   | 66 ++++++++++++-------------
 pkgs/by-name/me/metasploit/package.nix  |  4 +-
 4 files changed, 54 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index 6c73670512bf..de93465d59f3 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.12"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.13"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index f965b39b584c..15eebd19fd39 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: 65e386b4f3c7fe8c6f6892309dcd29c79cb8206b
-  ref: refs/tags/6.5.12
+  revision: fa6584a9661e3310efea8b72b6b359275ad5bfad
+  ref: refs/tags/6.5.13
   specs:
-    metasploit-framework (6.5.12)
+    metasploit-framework (6.5.13)
       aarch64
       abbrev
       actionpack (~> 8.1.4.1)
@@ -173,8 +173,8 @@ GEM
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
     aws-eventstream (1.4.1)
-    aws-partitions (1.1312.0)
-    aws-sdk-core (3.272.0)
+    aws-partitions (1.1315.0)
+    aws-sdk-core (3.273.0)
       aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
@@ -183,19 +183,19 @@ GEM
       jmespath (~> 1, >= 1.6.1)
       logger
       rexml (~> 3.4, >= 3.4.2)
-    aws-sdk-ec2 (1.674.0)
+    aws-sdk-ec2 (1.676.0)
       aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
     aws-sdk-ec2instanceconnect (1.88.0)
       aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-iam (1.168.0)
+    aws-sdk-iam (1.169.0)
       aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
     aws-sdk-kms (1.145.0)
       aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.245.2)
+    aws-sdk-s3 (1.246.1)
       aws-sdk-core (~> 3, >= 3.269.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
@@ -221,7 +221,7 @@ GEM
     concurrent-ruby (1.3.8)
     connection_pool (3.0.3)
     cookiejar (0.3.4)
-    crass (1.0.8)
+    crass (1.0.9)
     csv (3.3.7)
     daemons (1.4.1)
     date (3.4.1)
@@ -256,7 +256,7 @@ GEM
       net-http (~> 0.5)
     faraday-retry (2.4.0)
       faraday (~> 2.0)
-    faye-websocket (0.13.0)
+    faye-websocket (0.13.1)
       eventmachine (>= 0.12.0)
       websocket-driver (>= 0.9.0)
     ffi (1.16.3)
@@ -304,7 +304,7 @@ GEM
       crass (~> 1.0.2)
       nokogiri (>= 1.19.5)
     lru_redux (1.1.0)
-    mcp (1.11.0)
+    mcp (1.12.0)
       json_schemer (>= 2.4)
     metasm (1.0.6)
     metasploit-concern (5.0.8)
@@ -350,10 +350,10 @@ GEM
       recog
       webrick
     metasploit_payloads-mettle (1.0.49)
-    mime-types (3.7.0)
+    mime-types (3.7.1)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2026.1103)
+    mime-types-data (3.2026.1129)
     mini_portile2 (2.8.9)
     minitest (6.1.0)
       drb (~> 2.0)
@@ -417,8 +417,8 @@ GEM
       prettyprint
     prettyprint (0.2.1)
     prism (2.1.0)
-    public_suffix (7.0.5)
-    puma (8.1.3)
+    public_suffix (7.1.0)
+    puma (8.1.4)
       nio4r (~> 2.0)
     racc (1.8.1)
     rack (3.2.9)
@@ -546,7 +546,7 @@ GEM
       windows_error (>= 0.1.4)
     rubyntlm (0.6.8)
       base64
-    rubyzip (3.7.0)
+    rubyzip (3.7.1)
     sawyer (0.9.3)
       addressable (>= 2.3.5)
       faraday (>= 0.17.3, < 3)
@@ -573,7 +573,7 @@ GEM
       logger
       rack (>= 1, < 4)
     thor (1.5.0)
-    tilt (2.9.0)
+    tilt (2.10.0)
     timeout (0.6.1)
     tsort (0.2.0)
     ttfunk (1.8.0)
@@ -588,7 +588,7 @@ GEM
     warden (1.2.9)
       rack (>= 2.0.9)
     webrick (1.9.2)
-    websocket-driver (0.9.0)
+    websocket-driver (0.9.2)
       base64
       websocket-extensions (>= 0.2.0)
     websocket-extensions (0.3.0)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index 6ccb42ac07c8..a7bdc5d7288d 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -124,30 +124,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yn1xmsy0gci5cymp9ia7i7sh2gw2hx9msfv0s7pmqv3a3xzsiq8";
+      sha256 = "1ir1s0hx4nvhpqb7dkrklcfxpz84l4zr1wqzm2qq5adbhmjvlrc5";
       type = "gem";
     };
-    version = "1.1312.0";
+    version = "1.1315.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
+      sha256 = "0n3mbzv87rmrd669xxhklaafj9sv9bihdij125ajsqb90x5k2rsb";
       type = "gem";
     };
-    version = "3.272.0";
+    version = "3.273.0";
   };
   aws-sdk-ec2 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dm312wrfmw9y761a1n7sspjyv6dqh337xq0vmvz9k3nh9yhfdp6";
+      sha256 = "1s9ygzjpdr5splapg51m0wwkk9njsz1wmv79smqyiqxm8rl7ssn1";
       type = "gem";
     };
-    version = "1.674.0";
+    version = "1.676.0";
   };
   aws-sdk-ec2instanceconnect = {
     groups = [ "default" ];
@@ -164,10 +164,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xiy76zlgb9ka28ir5l4sp3fn2qb78k21w70fky735ijpwpi9wyi";
+      sha256 = "1zkna6vv5z0gczzcdlnq35q9p8m72m1hz4hi9dkjqb4fgn48r8w2";
       type = "gem";
     };
-    version = "1.168.0";
+    version = "1.169.0";
   };
   aws-sdk-kms = {
     groups = [ "default" ];
@@ -184,10 +184,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ymd9wa19ss5x8n29id6vhar50vacj1yfj1vdy68qwk9v6jxj0nz";
+      sha256 = "0f6hfljccjkm66i78vqmj7fgh3wcysj64lbh83kwbqdwr3kf37lf";
       type = "gem";
     };
-    version = "1.245.2";
+    version = "1.246.1";
   };
   aws-sdk-ssm = {
     groups = [ "default" ];
@@ -344,10 +344,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
+      sha256 = "0p11m8dwdw5vckkw1gkx7rfh3lf0hgkxs25gyfml4b8bdcjd8fax";
       type = "gem";
     };
-    version = "1.0.8";
+    version = "1.0.9";
   };
   csv = {
     groups = [ "default" ];
@@ -524,10 +524,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iawdrjir6x1a8a7var9j7vm35js3lz9wzlasy2ch7x10a81i0sc";
+      sha256 = "0s7zz5idsrnnx6kjvvjbfk78kbr60w67q8n56xjmzphlcv9bk0yj";
       type = "gem";
     };
-    version = "0.13.0";
+    version = "0.13.1";
   };
   ffi = {
     groups = [ "default" ];
@@ -794,10 +794,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00v5nvkwlj2lrv8ynpys03zmliz4pdslqlp092k39m7llcnrk13k";
+      sha256 = "0dr9zkvyi84hfg8fnad4anhvj07z5lcpxfrv11ickryaf7sqgjfm";
       type = "gem";
     };
-    version = "1.11.0";
+    version = "1.12.0";
   };
   metasm = {
     groups = [ "default" ];
@@ -834,12 +834,12 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "65e386b4f3c7fe8c6f6892309dcd29c79cb8206b";
-      sha256 = "1wycgr3j9rkhpmzvlrkwpcmimxl5d4awc4b7drpnn5gja0d1mb8a";
+      rev = "fa6584a9661e3310efea8b72b6b359275ad5bfad";
+      sha256 = "0yfkfp3xwc7z4wdgcv6l3kfgc0jwdjcwicbh4f5zlc6m6rp5fryn";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.12";
+    version = "6.5.13";
   };
   metasploit-model = {
     groups = [ "default" ];
@@ -886,20 +886,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mjyxl7c0xzyqdqa8r45hqg7jcw2prp3hkp39mdf223g4hfgdsyw";
+      sha256 = "0r00b6c129g73885ri9kzxsppsjfiwdad75dqvr3z7y0gnc5m64v";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   mime-types-data = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r6w8jg4zdy84wd6qg8yhr61xlvf1s0fmb00w0rzvwcmv2aaz9yd";
+      sha256 = "1jnghvdrmvbpz6zlr3x0vfrzm3h8xzgpm2416s1c9h978lw8j14a";
       type = "gem";
     };
-    version = "3.2026.1103";
+    version = "3.2026.1129";
   };
   mini_portile2 = {
     groups = [ "default" ];
@@ -1260,20 +1260,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08znfv30pxmdkjyihvbjqbvv874dj3nybmmyscl958dy3f7v12qs";
+      sha256 = "1fcxszrshl6qw1jgdfk0yf5yrg34ri8gjacznz9ixrshqqbyjp06";
       type = "gem";
     };
-    version = "7.0.5";
+    version = "7.1.0";
   };
   puma = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a63p02hgv785rkvkvhrcy244wdyx93i8nssy8z8l3zjn8gy2bd1";
+      sha256 = "04mrqi38hvxangxydwlanccd6n4vcbmhidh70g8mq18f7zprv1bi";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.4";
   };
   racc = {
     groups = [ "default" ];
@@ -1730,10 +1730,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
+      sha256 = "17jyr03d0j1vy15dfp6bg048g05w85pywanz1q62jal2k3va0fj8";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   sawyer = {
     groups = [ "default" ];
@@ -1860,10 +1860,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19d3k8ym9bj9j98zmc0pbjnwqdg4mqabnh8hm7lrdfhb5383amys";
+      sha256 = "1xx4pdlf8yqjaffwh465hg9q56a9093ibiyi0l5cgqg7jghk5j5q";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.10.0";
   };
   timeout = {
     groups = [ "default" ];
@@ -1970,10 +1970,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17xyml6kg0595nx6a2pa49cls7hkraxlrdazmwfpgdm11sncdz2d";
+      sha256 = "0xpm74rr517v5j7h3gs0qp9yh6i8yqjgg3pcibjfqivkk3ybf2g2";
       type = "gem";
     };
-    version = "0.9.0";
+    version = "0.9.2";
   };
   websocket-extensions = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index 140606deb759..8a142de32483 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.12";
+  version = "6.5.13";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-Cq0aGlDyFWtvbmcRxhVphfYaK7t8Zrp/vXDmJEd+zPM=";
+    hash = "sha256-1mdXbjbVMPqLI3CxyJlsXAL23BzUbPYaJ/8w3sd103k=";
   };
 
   __structuredAttrs = true;
