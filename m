From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] reckon: add logger gem
Date: Tue, 01 Dec 2026 15:05:43 +0000
Message-ID: <596139.patch.b003d1077d59@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/b003d1077d599c12b55269e8742208afa3501a6e
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/reckon/Gemfile      |  1 +
 pkgs/by-name/re/reckon/Gemfile.lock |  2 ++
 pkgs/by-name/re/reckon/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/re/reckon/Gemfile b/pkgs/by-name/re/reckon/Gemfile
index f708ddd93664..031a056f54a8 100644
--- a/pkgs/by-name/re/reckon/Gemfile
+++ b/pkgs/by-name/re/reckon/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'reckon'
+gem 'logger'
diff --git a/pkgs/by-name/re/reckon/Gemfile.lock b/pkgs/by-name/re/reckon/Gemfile.lock
index 4242ab5536c8..8f0007867bc0 100644
--- a/pkgs/by-name/re/reckon/Gemfile.lock
+++ b/pkgs/by-name/re/reckon/Gemfile.lock
@@ -5,6 +5,7 @@ GEM
     chronic (0.10.2)
     csv (3.3.5)
     highline (2.1.0)
+    logger (1.7.0)
     matrix (0.4.2)
     rchardet (1.8.0)
     reckon (0.11.1)
@@ -19,6 +20,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  logger
   reckon
 
 BUNDLED WITH
diff --git a/pkgs/by-name/re/reckon/gemset.nix b/pkgs/by-name/re/reckon/gemset.nix
index 1aae5dd9be0e..962526a82136 100644
--- a/pkgs/by-name/re/reckon/gemset.nix
+++ b/pkgs/by-name/re/reckon/gemset.nix
@@ -39,6 +39,16 @@
     };
     version = "2.1.0";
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
   matrix = {
     groups = [ "default" ];
     platforms = [ ];
