From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.3.11 -> 4.3.12
Date: Tue, 16 Sep 2025 13:41:51 +0000
Message-ID: <443436.patch.8125e43c204c@nixpkgs.nixlore.dev>
In-Reply-To: <443436@nixpkgs.nixlore.dev>
References: <443436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443436/commits/8125e43c204ce89a3e6460e7ee98bfe17fad8eb3
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v4.3.12
---
 pkgs/servers/mastodon/gemset.nix | 52 ++++++++++++++++----------------
 pkgs/servers/mastodon/source.nix |  4 +--
 2 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
index 37238f139612..9d49241967e9 100644
--- a/pkgs/servers/mastodon/gemset.nix
+++ b/pkgs/servers/mastodon/gemset.nix
@@ -11,10 +11,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03dai8z2dxb2cf29hp6md7bhysyipxvw2qnm2bj98yyrnaskfikn";
+      sha256 = "0dsyppp79da5p5jh3wxry08vy401xrff4sgww47i2l93mdyldpbr";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   actionmailbox = {
     dependencies = [
@@ -32,10 +32,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02inlpsmjz8rz159ljhzac1dvzq5k1pnmmx2pf4gmrj3zs4hbhn3";
+      sha256 = "0kmcvibpi4ppk1j1dkqhglix73xhyr29k6l2ziy92azy0b0isaqr";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   actionmailer = {
     dependencies = [
@@ -56,10 +56,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ncplhcrxldj6jvbaw9g8ik4cznjlf3lyfzgrwy0jfxjh3cdc4xj";
+      sha256 = "02w6kq5c2pjp1svfxxqqa46z6zgj2y7x6wybgpln9g5i3vn5yp3s";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   actionpack = {
     dependencies = [
@@ -83,10 +83,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "066p70mngqk8m7qp3wq2frbl1w8imdcrdxb06cxwq5izykcn7hib";
+      sha256 = "1za4sv0ch8j7adfldglp8jalcc8s68h031sqldw0f9pbmb4fvgx7";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   actiontext = {
     dependencies = [
@@ -101,10 +101,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v7psa946frm79x04vywnd0h069jgxy5xghm7y5sgijvmp7n3qmq";
+      sha256 = "01q275ihq4gds2yvlbzdpqap95z5divwany0x5lcnqhpc7j7hmjh";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   actionview = {
     dependencies = [
@@ -124,10 +124,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1apnqjfwbvyhf7svlamal1pvy2x78fk42lqbnllqwy816lhrlmcc";
+      sha256 = "1jd1biyrf3n45jilazfqli27jnlk60bpn82mi4i1wqxcgsn1djag";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   active_model_serializers = {
     dependencies = [
@@ -157,10 +157,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rspwfvhxs5by6im90rrjp2sy1wzdpcgb9xm0qfljk3zhmn3fcvn";
+      sha256 = "0kl0ppvvxhd4igaxpbn64yyam120vyf0h2bbzqs1xa6dqnjn5dmg";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   activemodel = {
     dependencies = [ "activesupport" ];
@@ -172,10 +172,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wci45aas8g909zby9j91m87ff5j28qwl0i7izzbszsahmk78wkl";
+      sha256 = "1df89b7pf66r5v6ixf2kn5mb3mzhpkggqqw544685vhlhrmabdjg";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   activerecord = {
     dependencies = [
@@ -191,10 +191,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qzij5xmsqqxsc9v9kil68aif5bvly06vqf4pnjrnfzkkdhd22pl";
+      sha256 = "0alxm4yk5zqnzfj8jj06cwfzgb3gvcvab8mzd0lgs9x75lmsfgcj";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   activestorage = {
     dependencies = [
@@ -208,10 +208,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qzz8dxwj70zys1lmqk1x0sl4rb7ddw6v2bgmpm6dijqd03qnsxf";
+      sha256 = "163wq77fx38vjdb4jhvfphahnrzdp2kq9ngg02g5y4zaghacp6pd";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   activesupport = {
     dependencies = [
@@ -238,10 +238,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f6gqyl49hdabid5jkrfq0127gd396srsgpy7p5ni61v8wp4h34z";
+      sha256 = "1lbfsgmbn87mim29v7h5w4v8zflhx6zxrbbp95hfmgxcr2wk204h";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   addressable = {
     dependencies = [ "public_suffix" ];
@@ -3346,10 +3346,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0148c00v3hks98rymdiilhjm0i8qw5fla4gww0fb94k3ggns5bh5";
+      sha256 = "0ikmj9p48n8mms39jq8w91y12cm7zmxc7a1r9i7vzfn509r0i4m2";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   rails-controller-testing = {
     dependencies = [
@@ -3444,10 +3444,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yz28fq55drl4c2dwgap96xcjf6qns2ghc3c3gffzm6yw9i5bq8b";
+      sha256 = "08fnm4bfkmjknnzmi1wkvyw9b2r4c5ammk0jzp4mgfgv1fgwh2mg";
       type = "gem";
     };
-    version = "7.1.5.1";
+    version = "7.1.5.2";
   };
   rainbow = {
     groups = [
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index 122ad9ffa42f..59a1bc3f7d93 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "4.3.11";
+  version = "4.3.12";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-21f1k6YvpB9YG/4nhobDsYG+vbWbv49+H4nI7eRKzc8=";
+    hash = "sha256-cWq8D9+rd8YMMyO3g9oV4iBam1D5bfYs3Zf9dhi2Wfo=";
 
     passthru = {
       inherit version;
