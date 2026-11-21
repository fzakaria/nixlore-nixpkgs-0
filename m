From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.9 -> 6.5.11
Date: Sat, 21 Nov 2026 02:14:03 +0000
Message-ID: <591127.patch.6d702dd9da92@nixpkgs.nixlore.dev>
In-Reply-To: <591127@nixpkgs.nixlore.dev>
References: <591127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591127/commits/6d702dd9da9296e9ad4b3745dbf65581d25c96e1
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |   2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 128 +++++++++----------
 pkgs/by-name/me/metasploit/gemset.nix   | 158 ++++++++++++------------
 pkgs/by-name/me/metasploit/package.nix  |   4 +-
 4 files changed, 146 insertions(+), 146 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index a949d689c491..0215308c0e97 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.9"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.11"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index aebe127940cf..64fd5f91bd01 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,14 +1,14 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: 325ed80f5137c37d4b0b785721e1d1f8c76cca00
-  ref: refs/tags/6.5.9
+  revision: 5eb06b8ddb15ad98b7f52e1eb31b3c052314ffb0
+  ref: refs/tags/6.5.11
   specs:
-    metasploit-framework (6.5.9)
+    metasploit-framework (6.5.11)
       aarch64
       abbrev
-      actionpack (~> 8.0.5)
-      activerecord (~> 8.0.5)
-      activesupport (~> 8.0.5)
+      actionpack (~> 8.1.4.1)
+      activerecord (~> 8.1.4.1)
+      activesupport (~> 8.1.4.1)
       aws-sdk-ec2
       aws-sdk-ec2instanceconnect
       aws-sdk-iam
@@ -76,7 +76,7 @@ GIT
       pg
       puma
       rack (~> 3.1)
-      railties (~> 8.0.5)
+      railties (~> 8.1.4.1)
       rasn1 (= 0.14.0)
       rb-readline
       recog
@@ -132,9 +132,9 @@ GEM
     Ascii85 (2.0.1)
     aarch64 (3.0.0)
     abbrev (0.1.2)
-    actionpack (8.0.5.2)
-      actionview (= 8.0.5.2)
-      activesupport (= 8.0.5.2)
+    actionpack (8.1.4.1)
+      actionview (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       nokogiri (>= 1.8.5)
       rack (>= 2.2.4)
       rack-session (>= 1.0.1)
@@ -142,26 +142,26 @@ GEM
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6)
       useragent (~> 0.16)
-    actionview (8.0.5.2)
-      activesupport (= 8.0.5.2)
+    actionview (8.1.4.1)
+      activesupport (= 8.1.4.1)
       builder (~> 3.1)
       erubi (~> 1.11)
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6, >= 1.7.2)
-    activemodel (8.0.5.2)
-      activesupport (= 8.0.5.2)
-    activerecord (8.0.5.2)
-      activemodel (= 8.0.5.2)
-      activesupport (= 8.0.5.2)
+    activemodel (8.1.4.1)
+      activesupport (= 8.1.4.1)
+    activerecord (8.1.4.1)
+      activemodel (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       timeout (>= 0.4.0)
-    activesupport (8.0.5.2)
+    activesupport (8.1.4.1)
       base64
-      benchmark (>= 0.3)
       bigdecimal
       concurrent-ruby (~> 1.0, >= 1.3.1)
       connection_pool (>= 2.2.5)
       drb
       i18n (>= 1.6, < 2)
+      json
       logger (>= 1.4.2)
       minitest (>= 5.1)
       securerandom (>= 0.3)
@@ -173,8 +173,8 @@ GEM
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
     aws-eventstream (1.4.1)
-    aws-partitions (1.1303.0)
-    aws-sdk-core (3.265.0)
+    aws-partitions (1.1310.0)
+    aws-sdk-core (3.271.1)
       aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
@@ -183,24 +183,24 @@ GEM
       jmespath (~> 1, >= 1.6.1)
       logger
       rexml (~> 3.4, >= 3.4.2)
-    aws-sdk-ec2 (1.665.0)
-      aws-sdk-core (~> 3, >= 3.265.0)
+    aws-sdk-ec2 (1.674.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-ec2instanceconnect (1.83.0)
-      aws-sdk-core (~> 3, >= 3.265.0)
+    aws-sdk-ec2instanceconnect (1.88.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-iam (1.161.0)
-      aws-sdk-core (~> 3, >= 3.265.0)
+    aws-sdk-iam (1.168.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-kms (1.140.0)
-      aws-sdk-core (~> 3, >= 3.265.0)
+    aws-sdk-kms (1.145.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.239.0)
-      aws-sdk-core (~> 3, >= 3.265.0)
+    aws-sdk-s3 (1.245.1)
+      aws-sdk-core (~> 3, >= 3.269.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
-    aws-sdk-ssm (1.230.0)
-      aws-sdk-core (~> 3, >= 3.265.0)
+    aws-sdk-ssm (1.237.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
     aws-sigv4 (1.12.1)
       aws-eventstream (~> 1, >= 1.0.2)
@@ -210,23 +210,23 @@ GEM
     benchmark (0.5.0)
     bigdecimal (3.3.1)
     bindata (2.4.15)
-    bootsnap (1.26.1)
+    bootsnap (1.26.2)
       msgpack (~> 1.5)
     bson (5.2.0)
     builder (3.3.0)
     chunky_png (1.4.0)
     concurrent-ruby (1.3.8)
-    connection_pool (3.0.2)
+    connection_pool (3.0.3)
     cookiejar (0.3.4)
     crass (1.0.8)
     csv (3.3.7)
     daemons (1.4.1)
     date (3.4.1)
-    dnsruby (1.74.0)
+    dnsruby (2.0.0)
       base64 (>= 0.2)
       logger (~> 1.6)
-      simpleidn (~> 0.2.1)
-    domain_name (0.7.20261031)
+      simpleidn (>= 0.2.1, < 0.4.0)
+    domain_name (0.7.20261117)
     drb (2.2.3)
     ed25519 (1.4.0)
     elftools (2.2.0)
@@ -253,9 +253,9 @@ GEM
       net-http (~> 0.5)
     faraday-retry (2.4.0)
       faraday (~> 2.0)
-    faye-websocket (0.12.0)
+    faye-websocket (0.13.0)
       eventmachine (>= 0.12.0)
-      websocket-driver (>= 0.8.0)
+      websocket-driver (>= 0.9.0)
     ffi (1.16.3)
     fiddle (1.1.8)
     filesize (0.2.0)
@@ -267,7 +267,7 @@ GEM
       builder (>= 2.1.2)
       rexml (~> 3.0)
     hana (1.3.7)
-    hashery (2.1.2)
+    hashery (2.2.2)
     hrr_rb_ssh (0.4.2)
     hrr_rb_ssh-ed25519 (0.4.2)
       ed25519 (~> 1.2)
@@ -276,13 +276,13 @@ GEM
     http-cookie (1.1.6)
       domain_name (~> 0.5)
     http_parser.rb (0.8.1)
-    httpclient (2.10.0)
+    httpclient (2.11.0)
       mutex_m
     i18n (1.15.2)
       concurrent-ruby (~> 1.0)
     io-console (0.9.5)
-    ipaddr (1.3.0)
-    irb (1.18.0)
+    ipaddr (1.3.1)
+    irb (1.19.0)
       pp (>= 0.6.0)
       prism (>= 1.3.0)
       rdoc (>= 4.0.0)
@@ -301,10 +301,10 @@ GEM
       crass (~> 1.0.2)
       nokogiri (>= 1.19.5)
     lru_redux (1.1.0)
-    mcp (1.9.0)
+    mcp (1.11.0)
       json_schemer (>= 2.4)
     metasm (1.0.6)
-    metasploit-concern (5.0.7)
+    metasploit-concern (5.0.8)
       activemodel (>= 7.0, < 9.0)
       activesupport (>= 7.0, < 9.0)
       drb
@@ -325,7 +325,7 @@ GEM
       rex-socket
       rubyntlm
       rubyzip (>= 3.1.1, < 4.0)
-    metasploit-model (5.0.6)
+    metasploit-model (5.0.8)
       activemodel (>= 7.0, < 9.0)
       activesupport (>= 7.0, < 9.0)
       bigdecimal
@@ -333,7 +333,7 @@ GEM
       mutex_m
       railties (>= 7.0, < 9.0)
     metasploit-payloads (2.0.257)
-    metasploit_data_models (6.0.19)
+    metasploit_data_models (6.0.20)
       activerecord (>= 7.0, < 9.0)
       activesupport (>= 7.0, < 9.0)
       arel-helpers
@@ -376,7 +376,7 @@ GEM
       net-ssh (>= 5.0.0, < 9.0.0)
     net-smtp (0.5.2)
       net-protocol
-    net-ssh (8.1.1)
+    net-ssh (8.1.2)
       logger
       openssl (>= 3.2.0)
     netrc (0.11.0)
@@ -415,11 +415,11 @@ GEM
     prettyprint (0.2.1)
     prism (2.1.0)
     public_suffix (7.0.5)
-    puma (8.0.2)
+    puma (8.1.2)
       nio4r (~> 2.0)
     racc (1.8.1)
-    rack (3.2.8)
-    rack-protection (4.2.1)
+    rack (3.2.9)
+    rack-protection (4.2.2)
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
       rack (>= 3.0.0, < 4)
@@ -437,9 +437,9 @@ GEM
     rails-html-sanitizer (1.7.2)
       loofah (~> 2.25, >= 2.25.3)
       nokogiri (>= 1.15.7, != 1.16.7, != 1.16.6, != 1.16.5, != 1.16.4, != 1.16.3, != 1.16.2, != 1.16.1, != 1.16.0.rc1, != 1.16.0)
-    railties (8.0.5.2)
-      actionpack (= 8.0.5.2)
-      activesupport (= 8.0.5.2)
+    railties (8.1.4.1)
+      actionpack (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       irb (~> 1.13)
       rackup (>= 1.0.0)
       rake (>= 12.2)
@@ -459,10 +459,10 @@ GEM
       prism (>= 1.6.0)
       rbs (>= 4.0.0)
       tsort
-    recog (3.1.37)
+    recog (3.1.38)
       nokogiri
     redcarpet (3.6.1)
-    regexp_parser (2.13.1)
+    regexp_parser (2.13.4)
     reline (0.7.0)
       io-console (~> 0.5)
     rest-client (2.1.0)
@@ -548,12 +548,12 @@ GEM
       addressable (>= 2.3.5)
       faraday (>= 0.17.3, < 3)
     securerandom (0.4.1)
-    simpleidn (0.2.3)
-    sinatra (4.2.1)
+    simpleidn (0.3.0)
+    sinatra (4.2.2)
       logger (>= 1.6.0)
       mustermann (~> 3.0)
       rack (>= 3.0.0, < 4)
-      rack-protection (= 4.2.1)
+      rack-protection (= 4.2.2)
       rack-session (>= 2.0.0, < 3)
       tilt (~> 2.0)
     sqlite3 (2.10.2)
@@ -585,10 +585,10 @@ GEM
     warden (1.2.9)
       rack (>= 2.0.9)
     webrick (1.9.2)
-    websocket-driver (0.8.2)
+    websocket-driver (0.9.0)
       base64
-      websocket-extensions (>= 0.1.0)
-    websocket-extensions (0.1.5)
+      websocket-extensions (>= 0.2.0)
+    websocket-extensions (0.2.0)
     win32api (0.1.0)
     windows_error (0.1.6)
     winrm (2.4.2)
@@ -604,7 +604,7 @@ GEM
     xdr (3.0.1)
       activemodel (>= 5.2.0)
       activesupport (>= 5.2.0)
-    xmlrpc (0.3.4)
+    xmlrpc (0.3.5)
       rexml
       webrick
     zeitwerk (2.8.3)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index 04e7b60d067a..850611244978 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -24,50 +24,50 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qdxmqk9li4l5jg3pr92g5v6zmcjv7lgdd2720am8a8r86la15jv";
+      sha256 = "0jybf0v6vw571dpybzva6r72cbiyxchgzqdx742yylr6pmy2wvwc";
       type = "gem";
     };
-    version = "8.0.5.2";
+    version = "8.1.4.1";
   };
   actionview = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aqw4jp7a3vw98hmzz00cxxsfi06vqsw1wcv1pd5wmas2r58pflb";
+      sha256 = "0azicca8i0l1rflz25vwzmaflvxyzkrjr2zyzigikh6hz2f4snyj";
       type = "gem";
     };
-    version = "8.0.5.2";
+    version = "8.1.4.1";
   };
   activemodel = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xgk2pvbwn3m8vxbpq864rjzjapa3pbch34x693nylf13mnziawa";
+      sha256 = "019806vxvjp20h7k7ngp8g0cafp67pi4p7kq5n5wkyvjac8ayg06";
       type = "gem";
     };
-    version = "8.0.5.2";
+    version = "8.1.4.1";
   };
   activerecord = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "052x0m33pnwcg8148kxpxv92bm5akli7qa522ybcm8lkhhlckazj";
+      sha256 = "11vywsy6rgih4w1annn784bjg7gnmz3l4pc3gy9i1lmml2f5jrdx";
       type = "gem";
     };
-    version = "8.0.5.2";
+    version = "8.1.4.1";
   };
   activesupport = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lfdgg2sc9ymzsy37nq2in0pyp0gklx0xbnm0f511j1w2g1wwfk7";
+      sha256 = "1mvy0408pvfs4wx9qvsa7jgaw6l9d0zwg2nvzjhqap563hs4zb0n";
       type = "gem";
     };
-    version = "8.0.5.2";
+    version = "8.1.4.1";
   };
   addressable = {
     groups = [ "default" ];
@@ -124,80 +124,80 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "174j69pvg2vfzv1q7236aq1bvfcdrf253xccwrzbhjjiir4bkssd";
+      sha256 = "1xp3x151zrjr1gz8m5x0i91gh5wsfkwm8byhalyq1i1yaqjsb5wg";
       type = "gem";
     };
-    version = "1.1303.0";
+    version = "1.1310.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06mwznandlsbaaygayyd3z8ggvcpkyqxdgp5a59ibzylv6l10abf";
+      sha256 = "0j4w10m02yd8sar72pw78p5ndp3v7q32h3sqzr5s8k9pxc96c07f";
       type = "gem";
     };
-    version = "3.265.0";
+    version = "3.271.1";
   };
   aws-sdk-ec2 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dz9zb08r6psmaqnlirlcmg2dvsai0ivzcglq7r0f6rp4z83306x";
+      sha256 = "1dm312wrfmw9y761a1n7sspjyv6dqh337xq0vmvz9k3nh9yhfdp6";
       type = "gem";
     };
-    version = "1.665.0";
+    version = "1.674.0";
   };
   aws-sdk-ec2instanceconnect = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1blp5n7yk3w9r0j7jffrhnjcvf6ajzj5j34zk938jl0wr7jx573j";
+      sha256 = "02vs9wkyi6v6399jxvb303a1i13g0f4ilcavg2knji664fkzg0a6";
       type = "gem";
     };
-    version = "1.83.0";
+    version = "1.88.0";
   };
   aws-sdk-iam = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lcmivqj99a9zrk6738n2x2vz5pm8b2dwf6ig49gny951cfr6v4x";
+      sha256 = "0xiy76zlgb9ka28ir5l4sp3fn2qb78k21w70fky735ijpwpi9wyi";
       type = "gem";
     };
-    version = "1.161.0";
+    version = "1.168.0";
   };
   aws-sdk-kms = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jg1phcp66f61vbbbrqqzavd5w81r9m663d1858gx02nbrwwz9qv";
+      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
       type = "gem";
     };
-    version = "1.140.0";
+    version = "1.145.0";
   };
   aws-sdk-s3 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l0sc99sbsj9wmvwf1568f2c1a5kj6imp8r57f3060bf0r9akhgn";
+      sha256 = "0fpqv9g3xjpgi2zx35nm8p1s7jc5hr6a8qraya5wxcpzmxwcws7n";
       type = "gem";
     };
-    version = "1.239.0";
+    version = "1.245.1";
   };
   aws-sdk-ssm = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g1krk7sfyqaqpjmsr1lpkvvww2nr9bnpzn11kz1mp2sr2ff0s2i";
+      sha256 = "1wyhgsiakg803siadnsg69yin4fba5nvn6knncbp363972ikc02d";
       type = "gem";
     };
-    version = "1.230.0";
+    version = "1.237.0";
   };
   aws-sigv4 = {
     groups = [ "default" ];
@@ -274,10 +274,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qk4l833mslv3bnazhj8mi1yf9gawbxnzmf14y337shkiw7xjnsv";
+      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
       type = "gem";
     };
-    version = "1.26.1";
+    version = "1.26.2";
   };
   bson = {
     groups = [ "default" ];
@@ -324,10 +324,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ifws3c4x7b54fv17sm4cca18d2pfw1saxpdji2lbd1f6xgbzrk";
+      sha256 = "0pnbi727fxfsaxzyjafzyx08w0pgw3fs5s067rsrd4q3w0zfxy70";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.0.3";
   };
   cookiejar = {
     groups = [ "default" ];
@@ -384,20 +384,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14v554cb5b14wikzlkhfbr8ms97rjx5ysci0bs8v8qlffrn770vs";
+      sha256 = "0znqclx1wps179q5b67rm6s3fixgzbipm2rdyzcsmd4ycr23rnwm";
       type = "gem";
     };
-    version = "1.74.0";
+    version = "2.0.0";
   };
   domain_name = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j8cbkf9z9fh324ym64q4y28nxdxrzmzkzpf97g044vqnk1g34b0";
+      sha256 = "17i6g4fv30vvspyrj44whsyyqn5kpy86sq0v0isjm2chc76adxhk";
       type = "gem";
     };
-    version = "0.7.20261031";
+    version = "0.7.20261117";
   };
   drb = {
     groups = [ "default" ];
@@ -524,10 +524,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qa2mf22893cf4w5zfqmmwli2rjpjrr51r7fp89hlv9hs3y7v7xd";
+      sha256 = "1iawdrjir6x1a8a7var9j7vm35js3lz9wzlasy2ch7x10a81i0sc";
       type = "gem";
     };
-    version = "0.12.0";
+    version = "0.13.0";
   };
   ffi = {
     groups = [ "default" ];
@@ -614,10 +614,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
+      sha256 = "1r8rbxcbnrnzs3c0vbx72z48fsh1xqbcjzachnm9r26bivcn8svq";
       type = "gem";
     };
-    version = "2.1.2";
+    version = "2.2.2";
   };
   hrr_rb_ssh = {
     groups = [ "default" ];
@@ -674,10 +674,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vd447rccs0cjdjpy9a88yvm6jg8r77gr5fw6wf9x2v1brdgc44c";
+      sha256 = "12gaajypppvd98nfnkgh5a88agn0kns6sm1jd68z2598za9xpfly";
       type = "gem";
     };
-    version = "2.10.0";
+    version = "2.11.0";
   };
   i18n = {
     groups = [ "default" ];
@@ -704,20 +704,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wlvsh8ah8vb85zhz9fyp8pz4f6jd3x0n086wvf4m93mw156chd8";
+      sha256 = "0cryhxm6297bgczlzsgpr3h9ag9966w7nqq1hk8i9k7knw8r4vkv";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.3.1";
   };
   irb = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs8a9vprg7s8krgq4s0pygr91hclqqyz98ik15p0m1sf2h5956y";
+      sha256 = "09qxdzs9q1780jmnp40nbzs42p2fl939z476l83gxjfnpnn5dvjm";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.19.0";
   };
   jmespath = {
     groups = [ "default" ];
@@ -794,10 +794,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15gjc93by7xfncmcw80fpacyjbzn53cbimfqrpibsalpml4hzpg4";
+      sha256 = "00v5nvkwlj2lrv8ynpys03zmliz4pdslqlp092k39m7llcnrk13k";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.11.0";
   };
   metasm = {
     groups = [ "default" ];
@@ -814,10 +814,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04x0pj4ks26ix65h4pgb49k4h4ql13p9n8y7nypd2cn20cxv89zg";
+      sha256 = "10d8pnb8pc0lyzxgpnzsmw0mgggny68kj0d9q5j9iir7kznrbdam";
       type = "gem";
     };
-    version = "5.0.7";
+    version = "5.0.8";
   };
   metasploit-credential = {
     groups = [ "default" ];
@@ -834,22 +834,22 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "325ed80f5137c37d4b0b785721e1d1f8c76cca00";
-      sha256 = "0r4z6l9plz34a2xqrhp5yffq9i6mgcg75m4w35fkwcvwhbgph5h1";
+      rev = "5eb06b8ddb15ad98b7f52e1eb31b3c052314ffb0";
+      sha256 = "0v5y5zdwg6g15qiwfbn5m8hkx376vrm44jfswiz639vqy1nsm4b3";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.9";
+    version = "6.5.11";
   };
   metasploit-model = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wpmi8b9w9yj8yvysq8p5b7ymb2jbxlzskba0l3g4vgj9xzyq063";
+      sha256 = "189gib0p7h80im7g554x84b70hbjac6xqwmzl1wx74zw1nr49b3q";
       type = "gem";
     };
-    version = "5.0.6";
+    version = "5.0.8";
   };
   metasploit-payloads = {
     groups = [ "default" ];
@@ -866,10 +866,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00nvk6y0n4x8cy78r9qd51h8y6rzfy6nhfvjzl9x70b6d4n1rq71";
+      sha256 = "13pbdkcsi05ma6s55h525syg3fzf10dh3lqir1kwbgccg5zari6s";
       type = "gem";
     };
-    version = "6.0.19";
+    version = "6.0.20";
   };
   metasploit_payloads-mettle = {
     groups = [ "default" ];
@@ -1036,10 +1036,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13aha95wri0ls7dpp6vwpfvxjb88sy47ivlnabjmq5c93xaam0w2";
+      sha256 = "13kp4bp2plxsayya3xpycah0p7imgxd36sr2nvdbidbhp9d29kkq";
       type = "gem";
     };
-    version = "8.1.1";
+    version = "8.1.2";
   };
   netrc = {
     groups = [ "default" ];
@@ -1270,10 +1270,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yw6nvkvddriacmva8hm0za0961d6j96dm7zm6748rmyzcfqgvf8";
+      sha256 = "1p7fdhxg6kgxgnn389dw12z3xm5m74wp06yimdg1gl54r4s9lv9s";
       type = "gem";
     };
-    version = "8.0.2";
+    version = "8.1.2";
   };
   racc = {
     groups = [ "default" ];
@@ -1290,20 +1290,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.8";
+    version = "3.2.9";
   };
   rack-protection = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b4bamcbpk29i7jvly3i7ayfj69yc1g03gm4s7jgamccvx12hvng";
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   rack-session = {
     groups = [ "default" ];
@@ -1360,10 +1360,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19lzj5mncy8r8w4jmicgib8pd0qyyrqrqrggv5yqifd16k0s4hsb";
+      sha256 = "10lpmaa7klwllkkfl4nh9nqp3vg2fv3i3gl83y0qkg1clssz8bpz";
       type = "gem";
     };
-    version = "8.0.5.2";
+    version = "8.1.4.1";
   };
   rake = {
     groups = [ "default" ];
@@ -1420,10 +1420,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rhar9j0264aqx4b2s3fwac7hrw3d4k0vs6vgz92hqi77bskmq88";
+      sha256 = "0cbpf356h82wzxg04yw4fqkgyrz61ij2mswzgygs1l5s6nvspnnp";
       type = "gem";
     };
-    version = "3.1.37";
+    version = "3.1.38";
   };
   redcarpet = {
     groups = [ "default" ];
@@ -1440,10 +1440,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jxl6c5cagjz5i5n9jplhdy2izad6wapmwgfhqggb22nqfvvdvas";
+      sha256 = "0fwarpnqm6b0vy4yx3mhrx12zi0v435d0ywm8q4z1rjp9y0lf18x";
       type = "gem";
     };
-    version = "2.13.1";
+    version = "2.13.4";
   };
   reline = {
     groups = [ "default" ];
@@ -1760,20 +1760,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a9c1mdy12y81ck7mcn9f9i2s2wwzjh1nr92ps354q517zq9dkh8";
+      sha256 = "00sdym5q3d9zg7lv47mjamzv67z1lfyd3gz9256v0g9gxl5p7jhj";
       type = "gem";
     };
-    version = "0.2.3";
+    version = "0.3.0";
   };
   sinatra = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "103h6wjpcqp3i034hi44za2v365yz7qk9s5df8lmasq43nqvkbmp";
+      sha256 = "0bylk92avw7pn2vkmiichv8p0a1zaflrgmd0dynxfrgb033663is";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   sqlite3 = {
     groups = [ "default" ];
@@ -1970,20 +1970,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
+      sha256 = "17xyml6kg0595nx6a2pa49cls7hkraxlrdazmwfpgdm11sncdz2d";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.0";
   };
   websocket-extensions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
+      sha256 = "12g5j493rhr7rr050l9jybmsimnz6vdnikm5my7dr2mahzvd1c3g";
       type = "gem";
     };
-    version = "0.1.5";
+    version = "0.2.0";
   };
   win32api = {
     groups = [ "default" ];
@@ -2030,10 +2030,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hjlvq952c80khrj084a3csawrwlshd1v3n8abv5hbpqry6y18jk";
+      sha256 = "0rkkjjliq36ir6y7ky7a7sj2by3jrmgfhzc5f8602m8lf40x4vli";
       type = "gem";
     };
-    version = "0.3.4";
+    version = "0.3.5";
   };
   zeitwerk = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index 62800696b7f4..d37eb43c0b49 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.9";
+  version = "6.5.11";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-ARZ434J8Mz5dGZzUch571cSEnfPlwoy7UGR8ehM1n2Q=";
+    hash = "sha256-Y5GqbfB4p2F+5NpJQmre5ow+IarFLscjLuGZx9svvmw=";
   };
 
   __structuredAttrs = true;
