From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] license_finder: add logger gem
Date: Tue, 01 Dec 2026 15:05:39 +0000
Message-ID: <596139.patch.6b188d99cac0@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/6b188d99cac05a9fde32312155aa17de98c8cac1
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/license_finder/Gemfile      |  1 +
 pkgs/by-name/li/license_finder/Gemfile.lock |  2 ++
 pkgs/by-name/li/license_finder/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/li/license_finder/Gemfile b/pkgs/by-name/li/license_finder/Gemfile
index 0a936674240b..42ac372b65b0 100644
--- a/pkgs/by-name/li/license_finder/Gemfile
+++ b/pkgs/by-name/li/license_finder/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'license_finder'
+gem 'logger'
diff --git a/pkgs/by-name/li/license_finder/Gemfile.lock b/pkgs/by-name/li/license_finder/Gemfile.lock
index 9a93db190583..886f94c2ba73 100644
--- a/pkgs/by-name/li/license_finder/Gemfile.lock
+++ b/pkgs/by-name/li/license_finder/Gemfile.lock
@@ -10,6 +10,7 @@ GEM
       tomlrb (>= 1.3, < 2.1)
       with_env (= 1.1.0)
       xml-simple (~> 1.1.9)
+    logger (1.7.0)
     rexml (3.4.4)
     rubyzip (2.4.1)
     thor (1.5.0)
@@ -23,6 +24,7 @@ PLATFORMS
 
 DEPENDENCIES
   license_finder
+  logger
 
 BUNDLED WITH
    2.7.2
diff --git a/pkgs/by-name/li/license_finder/gemset.nix b/pkgs/by-name/li/license_finder/gemset.nix
index 47ebf87d1915..8df7a21cb7f2 100644
--- a/pkgs/by-name/li/license_finder/gemset.nix
+++ b/pkgs/by-name/li/license_finder/gemset.nix
@@ -27,6 +27,16 @@
     };
     version = "7.2.1";
   };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
   rexml = {
     groups = [ "default" ];
     platforms = [ ];
