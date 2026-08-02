From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: 1.10.3 -> 1.14.0
Date: Sun, 02 Aug 2026 23:39:04 +0000
Message-ID: <548615.patch.8d37eb11b2a4@nixpkgs.nixlore.dev>
In-Reply-To: <548615@nixpkgs.nixlore.dev>
References: <548615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548615/commits/8d37eb11b2a49b142a70e13836357b2b8ea91ce0
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has updated rails, so the patch is no longer needed.
---
 .../dawarich/0002-rails-CVE-2026-66066.diff   | 180 ------------------
 pkgs/by-name/da/dawarich/gemset.nix           |   8 +-
 pkgs/by-name/da/dawarich/package.nix          |   5 -
 pkgs/by-name/da/dawarich/sources.json         |   6 +-
 4 files changed, 7 insertions(+), 192 deletions(-)
 delete mode 100644 pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff

diff --git a/pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff b/pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff
deleted file mode 100644
index 08feece3072b..000000000000
--- a/pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff
+++ /dev/null
@@ -1,180 +0,0 @@
-diff --git a/Gemfile b/Gemfile
-index 538d7431..3e53d850 100644
---- a/Gemfile
-+++ b/Gemfile
-@@ -51,7 +51,7 @@ gem 'pundit', '>= 2.5.1'
- gem 'rack-attack'
- gem 'rack-cors'
- gem 'rack-session', '>= 2.1.2'
--gem 'rails', '~> 8.1.3'
-+gem 'rails', '~> 8.1.3.1'
- gem 'rails_icons'
- gem 'redis'
- gem 'resolv-replace', '~> 0.2.0'
-diff --git a/Gemfile.lock b/Gemfile.lock
-index 49b5e58c..0ad5f2a0 100644
---- a/Gemfile.lock
-+++ b/Gemfile.lock
-@@ -12,29 +12,29 @@ GEM
-   specs:
-     action_text-trix (2.1.19)
-       railties
--    actioncable (8.1.3)
--      actionpack (= 8.1.3)
--      activesupport (= 8.1.3)
-+    actioncable (8.1.3.1)
-+      actionpack (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       nio4r (~> 2.0)
-       websocket-driver (>= 0.6.1)
-       zeitwerk (~> 2.6)
--    actionmailbox (8.1.3)
--      actionpack (= 8.1.3)
--      activejob (= 8.1.3)
--      activerecord (= 8.1.3)
--      activestorage (= 8.1.3)
--      activesupport (= 8.1.3)
-+    actionmailbox (8.1.3.1)
-+      actionpack (= 8.1.3.1)
-+      activejob (= 8.1.3.1)
-+      activerecord (= 8.1.3.1)
-+      activestorage (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       mail (>= 2.8.0)
--    actionmailer (8.1.3)
--      actionpack (= 8.1.3)
--      actionview (= 8.1.3)
--      activejob (= 8.1.3)
--      activesupport (= 8.1.3)
-+    actionmailer (8.1.3.1)
-+      actionpack (= 8.1.3.1)
-+      actionview (= 8.1.3.1)
-+      activejob (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       mail (>= 2.8.0)
-       rails-dom-testing (~> 2.2)
--    actionpack (8.1.3)
--      actionview (= 8.1.3)
--      activesupport (= 8.1.3)
-+    actionpack (8.1.3.1)
-+      actionview (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       nokogiri (>= 1.8.5)
-       rack (>= 2.2.4)
-       rack-session (>= 1.0.1)
-@@ -42,39 +42,39 @@ GEM
-       rails-dom-testing (~> 2.2)
-       rails-html-sanitizer (~> 1.6)
-       useragent (~> 0.16)
--    actiontext (8.1.3)
-+    actiontext (8.1.3.1)
-       action_text-trix (~> 2.1.15)
--      actionpack (= 8.1.3)
--      activerecord (= 8.1.3)
--      activestorage (= 8.1.3)
--      activesupport (= 8.1.3)
-+      actionpack (= 8.1.3.1)
-+      activerecord (= 8.1.3.1)
-+      activestorage (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       globalid (>= 0.6.0)
-       nokogiri (>= 1.8.5)
--    actionview (8.1.3)
--      activesupport (= 8.1.3)
-+    actionview (8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       builder (~> 3.1)
-       erubi (~> 1.11)
-       rails-dom-testing (~> 2.2)
-       rails-html-sanitizer (~> 1.6)
--    activejob (8.1.3)
--      activesupport (= 8.1.3)
-+    activejob (8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       globalid (>= 0.3.6)
--    activemodel (8.1.3)
--      activesupport (= 8.1.3)
--    activerecord (8.1.3)
--      activemodel (= 8.1.3)
--      activesupport (= 8.1.3)
-+    activemodel (8.1.3.1)
-+      activesupport (= 8.1.3.1)
-+    activerecord (8.1.3.1)
-+      activemodel (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       timeout (>= 0.4.0)
-     activerecord-postgis-adapter (11.1.1)
-       activerecord (~> 8.1.0)
-       rgeo-activerecord (~> 8.1.0)
--    activestorage (8.1.3)
--      actionpack (= 8.1.3)
--      activejob (= 8.1.3)
--      activerecord (= 8.1.3)
--      activesupport (= 8.1.3)
-+    activestorage (8.1.3.1)
-+      actionpack (= 8.1.3.1)
-+      activejob (= 8.1.3.1)
-+      activerecord (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       marcel (~> 1.0)
--    activesupport (8.1.3)
-+    activesupport (8.1.3.1)
-       base64
-       bigdecimal
-       concurrent-ruby (~> 1.0, >= 1.3.1)
-@@ -457,20 +457,20 @@ GEM
-       rack (>= 1.3)
-     rackup (2.3.1)
-       rack (>= 3)
--    rails (8.1.3)
--      actioncable (= 8.1.3)
--      actionmailbox (= 8.1.3)
--      actionmailer (= 8.1.3)
--      actionpack (= 8.1.3)
--      actiontext (= 8.1.3)
--      actionview (= 8.1.3)
--      activejob (= 8.1.3)
--      activemodel (= 8.1.3)
--      activerecord (= 8.1.3)
--      activestorage (= 8.1.3)
--      activesupport (= 8.1.3)
-+    rails (8.1.3.1)
-+      actioncable (= 8.1.3.1)
-+      actionmailbox (= 8.1.3.1)
-+      actionmailer (= 8.1.3.1)
-+      actionpack (= 8.1.3.1)
-+      actiontext (= 8.1.3.1)
-+      actionview (= 8.1.3.1)
-+      activejob (= 8.1.3.1)
-+      activemodel (= 8.1.3.1)
-+      activerecord (= 8.1.3.1)
-+      activestorage (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       bundler (>= 1.15.0)
--      railties (= 8.1.3)
-+      railties (= 8.1.3.1)
-     rails-dom-testing (2.3.0)
-       activesupport (>= 5.0.0)
-       minitest
-@@ -481,9 +481,9 @@ GEM
-     rails_icons (1.9.0)
-       icons (~> 0.9.0)
-       rails (>= 7.0)
--    railties (8.1.3)
--      actionpack (= 8.1.3)
--      activesupport (= 8.1.3)
-+    railties (8.1.3.1)
-+      actionpack (= 8.1.3.1)
-+      activesupport (= 8.1.3.1)
-       irb (~> 1.13)
-       rackup (>= 1.0.0)
-       rake (>= 12.2)
-@@ -780,7 +780,7 @@ DEPENDENCIES
-   rack-attack
-   rack-cors
-   rack-session (>= 2.1.2)
--  rails (~> 8.1.3)
-+  rails (~> 8.1.3.1)
-   rails_icons
-   redis
-   resolv-replace (~> 0.2.0)
diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index 870212ff4057..4ce10fbc6b93 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -1366,10 +1366,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ay31y1yl208xrpcsw6b0k4q309magq7q5prmdbb0lm9ampbqqlk";
+      sha256 = "0shwgjqbj856mb6m9kgkpy08nhym2gdvc2yaprlimfmky9y3n78z";
       type = "gem";
     };
-    version = "2.20.0";
+    version = "2.21.2";
   };
   json-jwt = {
     dependencies = [
@@ -1556,10 +1556,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ha9sgkfqna62c1basc17dkx91yk7ppgjq32k4nhrikirlz6g9kg";
+      sha256 = "1s30l5z7jkazgi4m6l6mh80rgsyhh2pp1pa5h70xclsj8z54wmq6";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.9.1";
   };
   marcel = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index c68bc1547b37..bb841683497d 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -35,11 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     patches = [
       # bundix and bundlerEnv fail with system-specific gems
       ./0001-build-ffi-gem.diff
-      # Ensure fix for CVE-2026-66066
-      # https://github.com/rails/rails/security/advisories/GHSA-xr9x-r78c-5hrm
-      # While Dawarich 1.10.3 already unintentionally patches this vulnerability,
-      # it is safer to bump rails to a fixed version.
-      ./0002-rails-CVE-2026-66066.diff
     ];
     postPatch = ''
       substituteInPlace ./Gemfile \
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 3268087118d6..c8bcf767ccc2 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.10.3",
-  "hash": "sha256-y4i4NJHoYAczMM3f8VQTNaFTP7jZiRxMZcCvmUIEIR4=",
-  "npmHash": "sha256-roVYRsYBOuDQf8vWiYIWevogArEZ1xre9sQues5E5VM="
+  "version": "1.14.0",
+  "hash": "sha256-ZIwhjWp+5R6EgvQ61U3nKByGPvYQVZd7izzgwwWpCOk=",
+  "npmHash": "sha256-WXwDi3K9s77+d/1lEOmUKeOZkcvUEsh8YnPztaqKHjk="
 }
