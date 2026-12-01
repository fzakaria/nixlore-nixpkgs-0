From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] foreman: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:33 +0000
Message-ID: <596139.patch.539676f6f3ea@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/539676f6f3eafc0dc63a8a02696119f0e368ae22
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fo/foreman/Gemfile      |  1 +
 pkgs/by-name/fo/foreman/Gemfile.lock |  2 ++
 pkgs/by-name/fo/foreman/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/fo/foreman/Gemfile b/pkgs/by-name/fo/foreman/Gemfile
index e25e6d790fc0..ed5a1acb90d2 100644
--- a/pkgs/by-name/fo/foreman/Gemfile
+++ b/pkgs/by-name/fo/foreman/Gemfile
@@ -1,3 +1,4 @@
 source "https://rubygems.org"
 
 gem "foreman"
+gem 'ostruct'
diff --git a/pkgs/by-name/fo/foreman/Gemfile.lock b/pkgs/by-name/fo/foreman/Gemfile.lock
index dac60786a63f..15ca4e3b5bf4 100644
--- a/pkgs/by-name/fo/foreman/Gemfile.lock
+++ b/pkgs/by-name/fo/foreman/Gemfile.lock
@@ -2,6 +2,7 @@ GEM
   remote: https://rubygems.org/
   specs:
     foreman (0.87.2)
+    ostruct (0.6.3)
 
 PLATFORMS
   aarch64-darwin
@@ -12,6 +13,7 @@ PLATFORMS
 
 DEPENDENCIES
   foreman
+  ostruct
 
 BUNDLED WITH
    2.2.20
diff --git a/pkgs/by-name/fo/foreman/gemset.nix b/pkgs/by-name/fo/foreman/gemset.nix
index 591cc3f454b6..2cbbcc3a3e72 100644
--- a/pkgs/by-name/fo/foreman/gemset.nix
+++ b/pkgs/by-name/fo/foreman/gemset.nix
@@ -9,4 +9,14 @@
     };
     version = "0.87.2";
   };
+  ostruct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "04nrir9wdpc4izqwqbysxyly8y7hsfr4fsv69rw91lfi9d5fv8lm";
+      type = "gem";
+    };
+    version = "0.6.3";
+  };
 }
