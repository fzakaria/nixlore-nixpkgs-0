From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.6 -> 6.5.8
Date: Fri, 23 Oct 2026 05:19:22 +0000
Message-ID: <577669.patch.67410e86f51a@nixpkgs.nixlore.dev>
In-Reply-To: <577669@nixpkgs.nixlore.dev>
References: <577669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577669/commits/67410e86f51acc59ef20aee882e6310cfcdc7030
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |  2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 65 ++++++++--------
 pkgs/by-name/me/metasploit/gemset.nix   | 98 ++++++++++++-------------
 pkgs/by-name/me/metasploit/package.nix  |  4 +-
 4 files changed, 84 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index bdea526f7199..ff514c0ea30a 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.6"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.8"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index f012e9f9c139..f5672c16550a 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: c9f124a1cc4f3c4c62c43322733b7ff8736767d1
-  ref: refs/tags/6.5.6
+  revision: 5a727164751eaabedc82d61282df1983e65fefbd
+  ref: refs/tags/6.5.8
   specs:
-    metasploit-framework (6.5.6)
+    metasploit-framework (6.5.8)
       aarch64
       abbrev
       actionpack (~> 8.0.5)
@@ -49,7 +49,7 @@ GIT
       metasploit-concern
       metasploit-credential (>= 6.0.21)
       metasploit-model
-      metasploit-payloads (= 2.0.247)
+      metasploit-payloads (= 2.0.257)
       metasploit_data_models (>= 6.0.15)
       metasploit_payloads-mettle (= 1.0.48)
       mqtt
@@ -169,11 +169,11 @@ GEM
       uri (>= 0.13.1)
     addressable (2.9.0)
       public_suffix (>= 2.0.2, < 8.0)
-    afm (1.0.0)
+    afm (1.0.1)
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
-    aws-eventstream (1.4.0)
-    aws-partitions (1.1293.0)
+    aws-eventstream (1.4.1)
+    aws-partitions (1.1298.0)
     aws-sdk-core (3.254.1)
       aws-eventstream (~> 1, >= 1.3.0)
       aws-partitions (~> 1, >= 1.992.0)
@@ -217,7 +217,7 @@ GEM
     concurrent-ruby (1.3.8)
     connection_pool (3.0.2)
     cookiejar (0.3.4)
-    crass (1.0.7)
+    crass (1.0.8)
     csv (3.3.6)
     daemons (1.4.1)
     date (3.4.1)
@@ -225,7 +225,7 @@ GEM
       base64 (>= 0.2)
       logger (~> 1.6)
       simpleidn (~> 0.2.1)
-    domain_name (0.6.20260921)
+    domain_name (0.7.20261007)
     drb (2.2.3)
     ed25519 (1.4.0)
     elftools (2.2.0)
@@ -244,11 +244,11 @@ GEM
     eventmachine (1.2.7)
     faker (3.8.0)
       i18n (>= 1.8.11, < 2)
-    faraday (2.14.4)
-      faraday-net_http (>= 2.0, < 3.5)
+    faraday (2.15.0)
+      faraday-net_http (>= 2.0, < 3.6)
       json
       logger
-    faraday-net_http (3.4.4)
+    faraday-net_http (3.5.0)
       net-http (~> 0.5)
     faraday-retry (2.4.0)
       faraday (~> 2.0)
@@ -280,7 +280,7 @@ GEM
     i18n (1.15.2)
       concurrent-ruby (~> 1.0)
     io-console (0.9.4)
-    ipaddr (1.2.9)
+    ipaddr (1.3.0)
     irb (1.18.0)
       pp (>= 0.6.0)
       prism (>= 1.3.0)
@@ -289,7 +289,7 @@ GEM
     jmespath (1.6.2)
     jsobfu (0.4.2)
       rkelly-remix
-    json (3.0.2)
+    json (3.1.0)
     json_schemer (2.5.0)
       bigdecimal
       hana (~> 1.3)
@@ -300,7 +300,7 @@ GEM
       crass (~> 1.0.2)
       nokogiri (>= 1.12.0)
     lru_redux (1.1.0)
-    mcp (1.7.0)
+    mcp (1.8.1)
       json_schemer (>= 2.4)
     metasm (1.0.6)
     metasploit-concern (5.0.7)
@@ -331,7 +331,7 @@ GEM
       drb
       mutex_m
       railties (>= 7.0, < 9.0)
-    metasploit-payloads (2.0.247)
+    metasploit-payloads (2.0.257)
     metasploit_data_models (6.0.19)
       activerecord (>= 7.0, < 9.0)
       activesupport (>= 7.0, < 9.0)
@@ -349,11 +349,9 @@ GEM
     mime-types (3.7.0)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2026.1006)
+    mime-types-data (3.2026.1020)
     mini_portile2 (2.8.9)
-    minitest (6.0.6)
-      drb (~> 2.0)
-      prism (~> 1.5)
+    minitest (5.27.0)
     mqtt (0.7.0)
       logger
     msgpack (1.8.5)
@@ -363,19 +361,21 @@ GEM
     net-http (0.10.0)
       net-protocol (>= 0.3.0)
       uri (>= 0.11.1)
-    net-imap (0.6.7)
+    net-imap (0.6.8)
       date
       net-protocol
-    net-ldap (0.20.0)
+    net-ldap (0.21.0)
       base64
       ostruct
     net-protocol (0.4.0)
       timeout
-    net-sftp (4.0.0)
-      net-ssh (>= 5.0.0, < 8.0.0)
+    net-sftp (4.0.1)
+      net-ssh (>= 5.0.0, < 9.0.0)
     net-smtp (0.5.2)
       net-protocol
-    net-ssh (7.3.6)
+    net-ssh (8.0.2)
+      logger
+      openssl (>= 3.2.0)
     netrc (0.11.0)
     network_interface (0.0.4)
     nexpose (7.3.0)
@@ -410,7 +410,7 @@ GEM
     pp (0.6.4)
       prettyprint
     prettyprint (0.2.1)
-    prism (1.9.0)
+    prism (2.0.0)
     public_suffix (7.0.5)
     puma (8.0.2)
       nio4r (~> 2.0)
@@ -423,7 +423,7 @@ GEM
     rack-session (2.1.2)
       base64 (>= 0.1.0)
       rack (>= 3.0.0)
-    rack-test (2.2.0)
+    rack-test (2.3.0)
       rack (>= 1.3)
     rackup (2.3.1)
       rack (>= 3)
@@ -456,7 +456,7 @@ GEM
       prism (>= 1.6.0)
       rbs (>= 4.0.0)
       tsort
-    recog (3.1.36)
+    recog (3.1.37)
       nokogiri
     redcarpet (3.6.1)
     regexp_parser (2.13.1)
@@ -475,7 +475,7 @@ GEM
       rex-core
       rex-struct2
       rex-text
-    rex-core (0.1.36)
+    rex-core (0.1.37)
     rex-encoder (0.1.10)
       metasm
       rex-arch
@@ -553,7 +553,7 @@ GEM
       rack-protection (= 4.2.1)
       rack-session (>= 2.0.0, < 3)
       tilt (~> 2.0)
-    sqlite3 (2.9.6)
+    sqlite3 (2.10.1)
       mini_portile2 (~> 2.8.0)
     sshkey (3.0.0)
     stringio (3.1.1)
@@ -587,14 +587,13 @@ GEM
     websocket-extensions (0.1.5)
     win32api (0.1.0)
     windows_error (0.1.6)
-    winrm (2.4.1)
+    winrm (2.4.2)
       base64 (~> 0.2)
       builder (>= 2.1.2)
-      erubi (~> 1.8)
       gssapi (~> 1.2)
       gyoku (~> 1.0)
       httpclient (~> 2.2, >= 2.2.0.2)
-      logger (~> 1.6)
+      logger (~> 1.5)
       nori (~> 2.0, >= 2.7.1)
       rexml (~> 3.0)
       rubyntlm (~> 0.6.0, >= 0.6.3)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index 3f9bb632852c..af1eae7227cd 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -84,10 +84,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ia5iw9xvvy1igaxsa08vvv4b5ry9ipyr18917pi8w0y4kvddm2v";
+      sha256 = "0yfqnxvpkx4bx1dy56f0xpdny39va4bxbfhjmqjhrmnam5p8rjag";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.0.1";
   };
   arel-helpers = {
     groups = [ "default" ];
@@ -114,20 +114,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fqqdqg15rgwgz3mn4pj91agd20csk9gbrhi103d20328dfghsqi";
+      sha256 = "15nf544xhbhxgm4d38479yifqjspa41ysjp58h1v0jyzc6fakdnf";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.4.1";
   };
   aws-partitions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p3jrq8g5r6q8ifwsppvwrl459hmlc8b6dgvb91mpix7hy004g6m";
+      sha256 = "0f19g55kqvxisvxpf4allqdhs8fgfznph062naxn3rbin9x70af7";
       type = "gem";
     };
-    version = "1.1293.0";
+    version = "1.1298.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
@@ -344,10 +344,10 @@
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
   csv = {
     groups = [ "default" ];
@@ -394,10 +394,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vgfimffni6yryk76k7grvixisaikbhc925fs3z07rpsd6gr8ddk";
+      sha256 = "0724q26k3q2wswg1mwwxhfl1zfgx7363ml1knj8ykgbxhfmwcxh9";
       type = "gem";
     };
-    version = "0.6.20260921";
+    version = "0.7.20261007";
   };
   drb = {
     groups = [ "default" ];
@@ -494,20 +494,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
+      sha256 = "1zsz6ghll6hqsrnbfxagvln58nw4zvyfjygnnjhi7nby33qfzq1v";
       type = "gem";
     };
-    version = "2.14.4";
+    version = "2.15.0";
   };
   faraday-net_http = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "125m3qri52vwh5v9dhq0dkqxf8629cxrf99yyc01pva72wasyy0f";
+      sha256 = "0difl8kbbhz1pirq8prpv42p0rgqfrrz8gfc93h4wx9q9v1r8w1f";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.5.0";
   };
   faraday-retry = {
     groups = [ "default" ];
@@ -704,10 +704,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dyy0g6cycszq2xsrcx3kxq3fa3zyxx9kxxcs8dgipj55rxqm18g";
+      sha256 = "0wlvsh8ah8vb85zhz9fyp8pz4f6jd3x0n086wvf4m93mw156chd8";
       type = "gem";
     };
-    version = "1.2.9";
+    version = "1.3.0";
   };
   irb = {
     groups = [ "default" ];
@@ -744,10 +744,10 @@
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
   json_schemer = {
     groups = [ "default" ];
@@ -794,10 +794,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dzb1j5iismzshkd20hchf24rxnmm9bpq93gg9vv0j5rfw8jdwxx";
+      sha256 = "1152gj27al3fz20y7zqzx7gy42a9x1laz0609dd7f0fz3qn9108v";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.8.1";
   };
   metasm = {
     groups = [ "default" ];
@@ -834,12 +834,12 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "c9f124a1cc4f3c4c62c43322733b7ff8736767d1";
-      sha256 = "0v2vqqa0d6lfykk96f13v2zia5a3a2ygf2z7p1vmhszwwbpdldfk";
+      rev = "5a727164751eaabedc82d61282df1983e65fefbd";
+      sha256 = "0f30cwqvkkmqmm47h0v8dskqj742plr6a0qa1g5b1xrizl80vqs6";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.6";
+    version = "6.5.8";
   };
   metasploit-model = {
     groups = [ "default" ];
@@ -856,10 +856,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13hpnymi8zah9xv44pij1am33662f924hhvj33ipg0ry9r6i8iz4";
+      sha256 = "17jn857wfyz5wnk6d7m75z8w1842ibxx05sdzgyskz5kazj96ia3";
       type = "gem";
     };
-    version = "2.0.247";
+    version = "2.0.257";
   };
   metasploit_data_models = {
     groups = [ "default" ];
@@ -896,10 +896,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bxfwiafwy50qlq5pz9kc61mcx21jg8gj1afb29z8mzqzprp6yb5";
+      sha256 = "01hd3ry6slb4x7hf9k1za0mw3f9gw1kh8w17fwk92d8ydivwqfvb";
       type = "gem";
     };
-    version = "3.2026.1006";
+    version = "3.2026.1020";
   };
   mini_portile2 = {
     groups = [ "default" ];
@@ -916,10 +916,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wfnqyfayx9n9j7x871v2ars4hjhfisi1dl24fa64ylq3mns6ghm";
+      sha256 = "1mbpz92ml19rcxxfjrj91gmkif9khb1xpzyw38f81rvglgw1ffrd";
       type = "gem";
     };
-    version = "6.0.6";
+    version = "5.27.0";
   };
   mqtt = {
     groups = [ "default" ];
@@ -986,20 +986,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q1nq8mx22v9sn1296s45nm6dni42y3m3s1f4pg5dn3mx4xmgjdm";
+      sha256 = "1ngnmjc7vc4k06dyapgid2gxc4si6yr092sidfps6r3v49ibnc7b";
       type = "gem";
     };
-    version = "0.6.7";
+    version = "0.6.8";
   };
   net-ldap = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wjkrvcwnxa6ggq0nfz004f1blm1c67fv7c6614sraak0wshn25j";
+      sha256 = "0ximwa5p19s0v9n96b9aclp18k07hwnmv9bdnzfav0g1f4r9xcyb";
       type = "gem";
     };
-    version = "0.20.0";
+    version = "0.21.0";
   };
   net-protocol = {
     groups = [ "default" ];
@@ -1016,10 +1016,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r33aa2d61hv1psm0l0mm6ik3ycsnq8symv7h84kpyf2b7493fv5";
+      sha256 = "1l12s12q4wl7fa0lfibppi8br5qd2r7cazywkm51y5phrbmv1375";
       type = "gem";
     };
-    version = "4.0.0";
+    version = "4.0.1";
   };
   net-smtp = {
     groups = [ "default" ];
@@ -1036,10 +1036,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jyf11l0p7nqkd5hwwz46gkshwfqh049gbhj3qigbfajwzfdwr1k";
+      sha256 = "16y2s4ww969wzjx4c0q0rx6jm6yj8xvfgidaf32gayvgpari084d";
       type = "gem";
     };
-    version = "7.3.6";
+    version = "8.0.2";
   };
   netrc = {
     groups = [ "default" ];
@@ -1250,10 +1250,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11ggfikcs1lv17nhmhqyyp6z8nq5pkfcj6a904047hljkxm0qlvv";
+      sha256 = "0fas79ghkr9pi3gj5yil9023h5fas85x9lgqbr2p3jn6y1318mgx";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "2.0.0";
   };
   public_suffix = {
     groups = [ "default" ];
@@ -1320,10 +1320,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      sha256 = "1s212a39z3v1ksgnhvwddsiq2n7dr4cqvzdnq4pmfb00rivx265i";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   rackup = {
     groups = [ "default" ];
@@ -1420,10 +1420,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bb1l8aj2m6dyr3ifa0rvya9rza42b5bhga4y2d40iivldsa1ppk";
+      sha256 = "0rhar9j0264aqx4b2s3fwac7hrw3d4k0vs6vgz92hqi77bskmq88";
       type = "gem";
     };
-    version = "3.1.36";
+    version = "3.1.37";
   };
   redcarpet = {
     groups = [ "default" ];
@@ -1490,10 +1490,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pqcxrx09lbbachpdhzwlfcrnnzspighysqslz3slfhcskygqq3s";
+      sha256 = "1cbmrh5zirf4ilgrj9fkix3zc0fmlhzb3qjx2x1pmmxhjpf3dlhs";
       type = "gem";
     };
-    version = "0.1.36";
+    version = "0.1.37";
   };
   rex-encoder = {
     groups = [ "default" ];
@@ -1780,10 +1780,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13nh4kd96d28dv3habjv2fiap30ccb73lz8mqx5d0834jl3fcvwm";
+      sha256 = "1x1zn43vs6g07ggpiv7h0qb89fyvs8kbsbadyhn8hrmpyn8jrrbs";
       type = "gem";
     };
-    version = "2.9.6";
+    version = "2.10.1";
   };
   sshkey = {
     groups = [ "default" ];
@@ -2010,10 +2010,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0whmmxvjancs90npw4rgca99i5wvpprk7nzg350q7wqqxih7m3wz";
+      sha256 = "1jmbg0f7qhc555af5k7ni5l75zqb1djgb2ki4dxhj574p5y3glqx";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.4.2";
   };
   xdr = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index 51eb43f40d73..bbfdee8686bd 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.6";
+  version = "6.5.8";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-0zXa7uL8a1h3uOcL97xQQxUVv9gjOJPm9I6aBhTGW2w=";
+    hash = "sha256-RuMNEP0x97DKCwoDZTK9ghyJp25oA3hIrbjOuTFnYDg=";
   };
 
   __structuredAttrs = true;
