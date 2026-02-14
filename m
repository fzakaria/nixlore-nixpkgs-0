From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ceedling: add missing updater, update ruby gems
Date: Sat, 14 Feb 2026 15:27:59 +0000
Message-ID: <490421.patch.fd27f14ca632@nixpkgs.nixlore.dev>
In-Reply-To: <490421@nixpkgs.nixlore.dev>
References: <490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490421/commits/fd27f14ca632c26bcddaf3d615ca164e6345b2eb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceedling/Gemfile.lock | 13 ++++++-------
 pkgs/by-name/ce/ceedling/gemset.nix   | 16 ++++++++--------
 2 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ce/ceedling/Gemfile.lock b/pkgs/by-name/ce/ceedling/Gemfile.lock
index e7a6b7c7082c..2107167bcbae 100644
--- a/pkgs/by-name/ce/ceedling/Gemfile.lock
+++ b/pkgs/by-name/ce/ceedling/Gemfile.lock
@@ -12,18 +12,17 @@ GEM
     deep_merge (1.2.2)
     diy (1.1.2)
       constructor (>= 1.0.0)
-    rake (13.2.1)
-    thor (1.3.2)
-    unicode-display_width (3.1.4)
-      unicode-emoji (~> 4.0, >= 4.0.4)
-    unicode-emoji (4.0.4)
+    rake (13.3.1)
+    thor (1.5.0)
+    unicode-display_width (3.2.0)
+      unicode-emoji (~> 4.1)
+    unicode-emoji (4.2.0)
 
 PLATFORMS
   ruby
-  x86_64-linux
 
 DEPENDENCIES
   ceedling
 
 BUNDLED WITH
-   2.5.9
+   2.7.2
diff --git a/pkgs/by-name/ce/ceedling/gemset.nix b/pkgs/by-name/ce/ceedling/gemset.nix
index 6c5566eb12e7..e36c4661c448 100644
--- a/pkgs/by-name/ce/ceedling/gemset.nix
+++ b/pkgs/by-name/ce/ceedling/gemset.nix
@@ -53,20 +53,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      sha256 = "175iisqb211n0qbfyqd8jz2g01q6xj038zjf4q0nm8k6kz88k7lc";
       type = "gem";
     };
-    version = "13.2.1";
+    version = "13.3.1";
   };
   thor = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      sha256 = "0wsy88vg2mazl039392hqrcwvs5nb9kq8jhhrrclir2px1gybag3";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.5.0";
   };
   unicode-display_width = {
     dependencies = [ "unicode-emoji" ];
@@ -74,19 +74,19 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1has87asspm6m9wgqas8ghhhwyf2i1yqrqgrkv47xw7jq3qjmbwc";
+      sha256 = "0hiwhnqpq271xqari6mg996fgjps42sffm9cpk6ljn8sd2srdp8c";
       type = "gem";
     };
-    version = "3.1.4";
+    version = "3.2.0";
   };
   unicode-emoji = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ajk6rngypm3chvl6r0vwv36q1931fjqaqhjjya81rakygvlwb1c";
+      sha256 = "03zqn207zypycbz5m9mn7ym763wgpk7hcqbkpx02wrbm1wank7ji";
       type = "gem";
     };
-    version = "4.0.4";
+    version = "4.2.0";
   };
 }
