From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.2 -> 6.5.3
Date: Sat, 05 Sep 2026 13:34:53 +0000
Message-ID: <560209.patch.92a9d056b2c4@nixpkgs.nixlore.dev>
In-Reply-To: <560209@nixpkgs.nixlore.dev>
References: <560209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560209/commits/92a9d056b2c4959163986c983b4bc651a503a460
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |  2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 22 +++++++-------
 pkgs/by-name/me/metasploit/gemset.nix   | 38 ++++++++++++-------------
 pkgs/by-name/me/metasploit/package.nix  |  6 ++--
 4 files changed, 34 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index 90f816ff8b1d..34c487f58803 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.2"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.3"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index 448ae6185c4a..901264754f9e 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: 75120f414c183dcb05c5d99d04f2d62bf538555a
-  ref: refs/tags/6.5.2
+  revision: 852d34c265298ab4fe8136d3b73e7639d61cd69e
+  ref: refs/tags/6.5.3
   specs:
-    metasploit-framework (6.5.2)
+    metasploit-framework (6.5.3)
       aarch64
       abbrev
       actionpack (~> 8.0.5)
@@ -173,7 +173,7 @@ GEM
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
     aws-eventstream (1.4.0)
-    aws-partitions (1.1281.0)
+    aws-partitions (1.1283.0)
     aws-sdk-core (3.254.1)
       aws-eventstream (~> 1, >= 1.3.0)
       aws-partitions (~> 1, >= 1.992.0)
@@ -182,7 +182,7 @@ GEM
       bigdecimal
       jmespath (~> 1, >= 1.6.1)
       logger
-    aws-sdk-ec2 (1.638.0)
+    aws-sdk-ec2 (1.644.0)
       aws-sdk-core (~> 3, >= 3.254.0)
       aws-sigv4 (~> 1.5)
     aws-sdk-ec2instanceconnect (1.74.0)
@@ -209,7 +209,7 @@ GEM
     benchmark (0.5.0)
     bigdecimal (4.1.2)
     bindata (2.4.15)
-    bootsnap (1.25.0)
+    bootsnap (1.26.0)
       msgpack (~> 1.5)
     bson (5.2.0)
     builder (3.3.0)
@@ -225,10 +225,10 @@ GEM
       base64 (>= 0.2)
       logger (~> 1.6)
       simpleidn (~> 0.2.1)
-    domain_name (0.6.20240107)
+    domain_name (0.6.20260902)
     drb (2.2.3)
     ed25519 (1.4.0)
-    elftools (2.0.0)
+    elftools (2.1.0)
       bindata (>= 2, < 4)
     em-http-request (1.1.7)
       addressable (>= 2.3.4)
@@ -370,7 +370,7 @@ GEM
     net-ldap (0.20.0)
       base64
       ostruct
-    net-protocol (0.2.2)
+    net-protocol (0.3.0)
       timeout
     net-sftp (4.0.0)
       net-ssh (>= 5.0.0, < 8.0.0)
@@ -497,7 +497,7 @@ GEM
       rex-arch
     rex-ole (0.1.9)
       rex-text
-    rex-powershell (0.1.103)
+    rex-powershell (0.1.105)
       bigdecimal
       rex-random_identifier
       rex-text
@@ -539,7 +539,7 @@ GEM
       windows_error (>= 0.1.4)
     rubyntlm (0.6.5)
       base64
-    rubyzip (3.5.0)
+    rubyzip (3.6.0)
     sawyer (0.9.3)
       addressable (>= 2.3.5)
       faraday (>= 0.17.3, < 3)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index fa951b8f2180..e2be5fab2c37 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -124,10 +124,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v424xj0szmlki0g2zzd9f5i1yq8giccdn7w3q57kav8l3bcgz4p";
+      sha256 = "1ppin425pfd6agxbyqmav7vb60yl0k94f6h4laqc4zpbcp5sjnqj";
       type = "gem";
     };
-    version = "1.1281.0";
+    version = "1.1283.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
@@ -144,10 +144,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00383p597x4n3dl9knmvpjxldv226hzrv9qaj5ry3a3yby9zz67a";
+      sha256 = "177514whbsdapxn2svmwwvjdzji6zy784v7l3p40df9kjvhf4jwq";
       type = "gem";
     };
-    version = "1.638.0";
+    version = "1.644.0";
   };
   aws-sdk-ec2instanceconnect = {
     groups = [ "default" ];
@@ -274,10 +274,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kzzpigr9nh7qcj6b3c03ffzq4xrcighjpa66cx05d4w1xyrw1a1";
+      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
       type = "gem";
     };
-    version = "1.25.0";
+    version = "1.26.0";
   };
   bson = {
     groups = [ "default" ];
@@ -394,10 +394,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cyr2xm576gqhqicsyqnhanni47408w2pgvrfi8pd13h2li3nsaz";
+      sha256 = "0hm08nyab376ix98d2mb6ka47q9qzzg4ylzn0bn8bp3p1a77zb2g";
       type = "gem";
     };
-    version = "0.6.20240107";
+    version = "0.6.20260902";
   };
   drb = {
     groups = [ "default" ];
@@ -424,10 +424,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08698s15r50hkbk31bmhlvy99mrn5cf8l304rfhashzky1ccvwba";
+      sha256 = "1x0abdmccikmnahfhcyfzd23lkzs1m8kbq5c4q0y5y6ri5rr64f1";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.1.0";
   };
   em-http-request = {
     groups = [ "default" ];
@@ -844,12 +844,12 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "75120f414c183dcb05c5d99d04f2d62bf538555a";
-      sha256 = "06z8jqr6k51gdzc9gvsfbn2zhgslxrvycwvv4xhv897g9bzql5yp";
+      rev = "852d34c265298ab4fe8136d3b73e7639d61cd69e";
+      sha256 = "17v4vc38ah60b8kbpsmn0gv6qn4i91schc1bgldgs8hr3hmd53di";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.2";
+    version = "6.5.3";
   };
   metasploit-model = {
     groups = [ "default" ];
@@ -1026,10 +1026,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
+      sha256 = "0wklahcafcib6jwrr3angj7zzcb9csq3c0xj3axldb8w9wyhqcds";
       type = "gem";
     };
-    version = "0.2.2";
+    version = "0.3.0";
   };
   net-sftp = {
     groups = [ "default" ];
@@ -1570,10 +1570,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i6s7iayy4ambrc7i1s9sm1h1y6khww4ppahawfkgrhb5cfcr5zj";
+      sha256 = "0wjqvi4h0icmk80w0s38i6i2r76phc2v73f6709j173w25p47dyj";
       type = "gem";
     };
-    version = "0.1.103";
+    version = "0.1.105";
   };
   rex-random_identifier = {
     groups = [ "default" ];
@@ -1740,10 +1740,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z4d1wgn8868ll0zkjgii21cskhvydry8kfayribcjd86zbljz7p";
+      sha256 = "15dnb2admqpyw6ipxbaqj4cnfwldwkm11gwrzlf2sa329pa99296";
       type = "gem";
     };
-    version = "3.5.0";
+    version = "3.6.0";
   };
   sawyer = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index 5352dcf589a8..c13a9ed5a9cd 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.2";
+  version = "6.5.3";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-1xeK/0rvJLRhJ3tz5nfuVD/4hV1O75fYby+UaTKW6Bs=";
+    hash = "sha256-sY3SKhwZIv0afSswyHRIkVhs9gO26rsmWsBAhQbbZJ8=";
   };
 
   __structuredAttrs = true;
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Patch the boot script to disable bootsnap.
     # Bootsnap tries to write cache files to the frozen /nix/store, causing a crash on startup.
-    sed -i '/bootsnap\/setup/d' config/boot.rb
+    sed -i '/Bootsnap\.setup/d' config/boot.rb
 
     # Remove the strict version check for ActionView.
     # Metasploit upstream enforces a specific patch version (e.g., 7.2.2.2), but our bundler
