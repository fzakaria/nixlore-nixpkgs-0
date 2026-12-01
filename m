From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] image_optim: add logger gem
Date: Tue, 01 Dec 2026 15:05:38 +0000
Message-ID: <596139.patch.7d4c3ae7b5f2@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/7d4c3ae7b5f210c01efda2801d9b577f065ac38f
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/im/image_optim/Gemfile      |  1 +
 pkgs/by-name/im/image_optim/Gemfile.lock |  2 ++
 pkgs/by-name/im/image_optim/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/im/image_optim/Gemfile b/pkgs/by-name/im/image_optim/Gemfile
index d6a0f13a4c1a..61d1ef9fdd56 100644
--- a/pkgs/by-name/im/image_optim/Gemfile
+++ b/pkgs/by-name/im/image_optim/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'image_optim'
+gem 'logger'
diff --git a/pkgs/by-name/im/image_optim/Gemfile.lock b/pkgs/by-name/im/image_optim/Gemfile.lock
index 3d3226db6a52..ee21f125d025 100644
--- a/pkgs/by-name/im/image_optim/Gemfile.lock
+++ b/pkgs/by-name/im/image_optim/Gemfile.lock
@@ -11,6 +11,7 @@ GEM
       progress (~> 3.0, >= 3.0.1)
     image_size (3.4.0)
     in_threads (1.6.0)
+    logger (1.7.0)
     progress (3.6.0)
 
 PLATFORMS
@@ -18,6 +19,7 @@ PLATFORMS
 
 DEPENDENCIES
   image_optim
+  logger
 
 BUNDLED WITH
    2.5.22
diff --git a/pkgs/by-name/im/image_optim/gemset.nix b/pkgs/by-name/im/image_optim/gemset.nix
index dc819eefa1ea..f8657bcc7ef9 100644
--- a/pkgs/by-name/im/image_optim/gemset.nix
+++ b/pkgs/by-name/im/image_optim/gemset.nix
@@ -56,6 +56,16 @@
     };
     version = "1.6.0";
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
   progress = {
     groups = [ "default" ];
     platforms = [ ];
