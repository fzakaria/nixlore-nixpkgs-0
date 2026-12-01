From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] cddl: add pstore gem
Date: Tue, 01 Dec 2026 15:05:28 +0000
Message-ID: <596139.patch.1f4e6649535f@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/1f4e6649535f57874cf0c118de59b0e6325dc3d7
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cd/cddl/Gemfile      |  1 +
 pkgs/by-name/cd/cddl/Gemfile.lock |  2 ++
 pkgs/by-name/cd/cddl/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/cd/cddl/Gemfile b/pkgs/by-name/cd/cddl/Gemfile
index c6ecd4761427..4c52ab4f71fa 100644
--- a/pkgs/by-name/cd/cddl/Gemfile
+++ b/pkgs/by-name/cd/cddl/Gemfile
@@ -2,3 +2,4 @@ source 'https://rubygems.org'
 gem 'cddl'
 
 gem "base64", "~> 0.2.0"
+gem 'pstore'
diff --git a/pkgs/by-name/cd/cddl/Gemfile.lock b/pkgs/by-name/cd/cddl/Gemfile.lock
index 3e50a9115688..06a2e1733768 100644
--- a/pkgs/by-name/cd/cddl/Gemfile.lock
+++ b/pkgs/by-name/cd/cddl/Gemfile.lock
@@ -30,6 +30,7 @@ GEM
     json_pure (2.8.1)
     neatjson (0.10.5)
     polyglot (0.3.5)
+    pstore (0.3.0)
     regexp-examples (1.5.1)
     scanf (1.0.0)
     treetop (1.6.14)
@@ -41,6 +42,7 @@ PLATFORMS
 DEPENDENCIES
   base64 (~> 0.2.0)
   cddl
+  pstore
 
 BUNDLED WITH
    2.6.6
diff --git a/pkgs/by-name/cd/cddl/gemset.nix b/pkgs/by-name/cd/cddl/gemset.nix
index 79a423bc148a..70d35b38f2d1 100644
--- a/pkgs/by-name/cd/cddl/gemset.nix
+++ b/pkgs/by-name/cd/cddl/gemset.nix
@@ -158,6 +158,16 @@
     };
     version = "0.3.5";
   };
+  pstore = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0agqg0p9ipg3hkxjmsyz4j8lmjn53z8f3rfxhwsrpff8rmbqv24p";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   regexp-examples = {
     groups = [ "default" ];
     platforms = [ ];
