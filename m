From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized: 0.34.3 -> 0.35.0
Date: Wed, 07 Jan 2026 19:39:32 +0000
Message-ID: <477848.patch.d2d0704d135d@nixpkgs.nixlore.dev>
In-Reply-To: <477848@nixpkgs.nixlore.dev>
References: <477848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477848/commits/d2d0704d135d5d3adc0a51018f5b98e2530bed31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25c7ba0529c82cd0a8806655fe3a125d80796397)
---
 pkgs/by-name/ox/oxidized/Gemfile      |  4 ++--
 pkgs/by-name/ox/oxidized/Gemfile.lock | 22 +++++++++++-----------
 pkgs/by-name/ox/oxidized/gemset.nix   |  8 ++++----
 3 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ox/oxidized/Gemfile b/pkgs/by-name/ox/oxidized/Gemfile
index b53b3a66b17a..a7d824ee67ae 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile
+++ b/pkgs/by-name/ox/oxidized/Gemfile
@@ -1,6 +1,6 @@
 source 'https://rubygems.org'
 
-gem 'oxidized', '0.34.3'
-gem 'oxidized-web', '0.17.1'
+gem 'oxidized', '0.35.0'
+gem 'oxidized-web', '0.18.0'
 gem 'oxidized-script', '0.7.0'
 gem 'psych', '~> 5.0'
diff --git a/pkgs/by-name/ox/oxidized/Gemfile.lock b/pkgs/by-name/ox/oxidized/Gemfile.lock
index d07391659612..9dd1cba4846d 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile.lock
+++ b/pkgs/by-name/ox/oxidized/Gemfile.lock
@@ -31,7 +31,7 @@ GEM
     net-ssh (7.3.0)
     net-telnet (0.2.0)
     nio4r (2.7.4)
-    oxidized (0.34.3)
+    oxidized (0.35.0)
       asetus (~> 0.4)
       bcrypt_pbkdf (~> 1.0)
       ed25519 (~> 1.2)
@@ -49,16 +49,16 @@ GEM
     oxidized-script (0.7.0)
       oxidized (~> 0.29)
       slop (~> 4.6)
-    oxidized-web (0.17.1)
+    oxidized-web (0.18.0)
       charlock_holmes (>= 0.7.5, < 0.8.0)
       emk-sinatra-url-for (~> 0.2)
-      haml (>= 6.0.0, < 6.4.0)
-      htmlentities (>= 4.3.0, < 4.4.0)
-      json (>= 2.3.0, < 2.14.0)
-      oxidized (~> 0.34.1)
-      puma (~> 6.6.0)
-      sinatra (~> 4.1.1)
-      sinatra-contrib (~> 4.1.1)
+      haml (>= 6.0.0, < 7.0.0)
+      htmlentities (>= 4.3.0, < 4.5.0)
+      json (>= 2.3.0, < 2.17.0)
+      oxidized (>= 0.34.1)
+      puma (>= 6.6, < 7.2)
+      sinatra (>= 4.1.1, < 4.3.0)
+      sinatra-contrib (>= 4.1.1, < 4.3.0)
     psych (5.2.6)
       date
       stringio
@@ -105,9 +105,9 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
-  oxidized (= 0.34.3)
+  oxidized (= 0.35.0)
   oxidized-script (= 0.7.0)
-  oxidized-web (= 0.17.1)
+  oxidized-web (= 0.18.0)
   psych (~> 5.0)
 
 BUNDLED WITH
diff --git a/pkgs/by-name/ox/oxidized/gemset.nix b/pkgs/by-name/ox/oxidized/gemset.nix
index 7ced50f6feab..2f22f3817c98 100644
--- a/pkgs/by-name/ox/oxidized/gemset.nix
+++ b/pkgs/by-name/ox/oxidized/gemset.nix
@@ -243,10 +243,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16k60qxp2lw8l4ny21rk0m6vx3lipdhxp0lslmwn7gqi8wyw6ra8";
+      sha256 = "1s7v9w357bc5xb89an4kclqmfjv2j6p9gnvsf7s2mnrgg482j76v";
       type = "gem";
     };
-    version = "0.34.3";
+    version = "0.35.0";
   };
   oxidized-script = {
     dependencies = [
@@ -278,10 +278,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kcc7qlz3w530ssfnc7rgqhcwc4f4k3lbgayffwhnzl73s8mdld9";
+      sha256 = "19sz075liiqim98jvnb3jawxdpd8kk146bwvqzwvmimbgdzf8xfr";
       type = "gem";
     };
-    version = "0.17.1";
+    version = "0.18.0";
   };
   psych = {
     dependencies = [
