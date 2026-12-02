From: "stephenyeargin" <stephen.yeargin@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpm: 1.16.0 -> 1.18.0
Date: Wed, 02 Dec 2026 20:21:11 +0000
Message-ID: <596790.patch.d5ae3806dd23@nixpkgs.nixlore.dev>
In-Reply-To: <596790@nixpkgs.nixlore.dev>
References: <596790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596790/commits/d5ae3806dd23ca5a508076947d9177f26e0c6cdc
X-GitHub-Login: stephenyeargin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/fp/fpm/Gemfile.lock | 24 ++++++++++++------------
 pkgs/by-name/fp/fpm/gemset.nix   | 32 ++++++++++++++++----------------
 2 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/fp/fpm/Gemfile.lock b/pkgs/by-name/fp/fpm/Gemfile.lock
index ab4520e7bdd8..32753cc7ba54 100644
--- a/pkgs/by-name/fp/fpm/Gemfile.lock
+++ b/pkgs/by-name/fp/fpm/Gemfile.lock
@@ -2,28 +2,28 @@ GEM
   remote: https://rubygems.org/
   specs:
     arr-pm (0.0.12)
-    backports (3.25.1)
-    cabin (0.9.0)
-    clamp (1.3.2)
-    dotenv (3.1.7)
-    fpm (1.16.0)
+    backports (3.25.3)
+    cabin (0.9.1)
+    clamp (1.5.2)
+    dotenv (2.8.1)
+    fpm (1.18.0)
       arr-pm (~> 0.0.11)
       backports (>= 2.6.2)
-      cabin (>= 0.6.0)
+      cabin (>= 0.9.1)
       clamp (>= 1.0.0)
       pleaserun (~> 0.0.29)
       rexml
       stud
     insist (1.0.0)
-    mustache (0.99.8)
-    pleaserun (0.0.32)
+    mustache (1.1.3)
+    pleaserun (0.0.35)
       cabin (> 0)
       clamp
-      dotenv
+      dotenv (~> 2)
       insist
-      mustache (= 0.99.8)
+      mustache (~> 1.1, >= 1.1.3)
       stud
-    rexml (3.4.1)
+    rexml (3.4.4)
     stud (0.0.23)
 
 PLATFORMS
@@ -33,4 +33,4 @@ DEPENDENCIES
   fpm
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/fp/fpm/gemset.nix b/pkgs/by-name/fp/fpm/gemset.nix
index 877c7eafe1b5..497bbf353ae5 100644
--- a/pkgs/by-name/fp/fpm/gemset.nix
+++ b/pkgs/by-name/fp/fpm/gemset.nix
@@ -14,40 +14,40 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n2awv56zgizrzvjn2snv98dpnwx78pfs090y4ycdfadnjfvr7s3";
+      sha256 = "0dbjl5ilyzlhl4p60pq41kdy4j8bg21f4m1vccawlh1wvhr8sacl";
       type = "gem";
     };
-    version = "3.25.1";
+    version = "3.25.3";
   };
   cabin = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b3b8j3iqnagjfn1261b9ncaac9g44zrx1kcg81yg4z9i513kici";
+      sha256 = "0b9jw1v1f476x0y38hn8f7nfv7wydq1skw1kdvxsi6q3z1d3ijfw";
       type = "gem";
     };
-    version = "0.9.0";
+    version = "0.9.1";
   };
   clamp = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08m0syh06bhx8dqn560ivjg96l5cs5s3l9jh2szsnlcdcyl9jsjg";
+      sha256 = "1p2abxshwvj3khg7k3cfg3kcghqj9jfz6yh9nmz48q4vbhp23v9g";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.5.2";
   };
   dotenv = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wrw6fm0s38cd6h55w79bkvjhcj2zfkargjpws4kilkmhr3xyw66";
+      sha256 = "1n0pi8x8ql5h1mijvm8lgn6bhq4xjb5a500p5r1krq4s6j9lg565";
       type = "gem";
     };
-    version = "3.1.7";
+    version = "2.8.1";
   };
   fpm = {
     dependencies = [
@@ -63,10 +63,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pxmglms9cz11dn72zz31hq2s2ndjkhj3qzjiqxrvpzv7ihzxsnr";
+      sha256 = "11d18vyzkmcdarzw8nk16frxjvhwxz31li1mmgx8gihc3valarkc";
       type = "gem";
     };
-    version = "1.16.0";
+    version = "1.18.0";
   };
   insist = {
     groups = [ "default" ];
@@ -83,10 +83,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g5hplm0k06vwxwqzwn1mq5bd02yp0h3rym4zwzw26aqi7drcsl2";
+      sha256 = "1hlks2kkf3drbjb811cxyfp8f84rn9kjh9icms7idbz42ymgxgbm";
       type = "gem";
     };
-    version = "0.99.8";
+    version = "1.1.3";
   };
   pleaserun = {
     dependencies = [
@@ -101,20 +101,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aykf0l8327bqkkf5xd9jcglsib973zpy37cfnlf4j0vp0cdpn2d";
+      sha256 = "108pwb5ps290kj69a22mqiyqlj3gv8k4vxlyf170k2ngh51apmcb";
       type = "gem";
     };
-    version = "0.0.32";
+    version = "0.0.35";
   };
   rexml = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
       type = "gem";
     };
-    version = "3.4.1";
+    version = "3.4.4";
   };
   stud = {
     groups = [ "default" ];
