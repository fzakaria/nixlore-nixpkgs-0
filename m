From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] coltrane: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:30 +0000
Message-ID: <596139.patch.817a1a0c0705@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/817a1a0c0705ae43cd44a5f438b945879e847a79
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coltrane/Gemfile      |  1 +
 pkgs/by-name/co/coltrane/Gemfile.lock |  2 ++
 pkgs/by-name/co/coltrane/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/co/coltrane/Gemfile b/pkgs/by-name/co/coltrane/Gemfile
index 58f66b02a9a7..95c6f6f6cf40 100644
--- a/pkgs/by-name/co/coltrane/Gemfile
+++ b/pkgs/by-name/co/coltrane/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'coltrane'
+gem 'ostruct'
diff --git a/pkgs/by-name/co/coltrane/Gemfile.lock b/pkgs/by-name/co/coltrane/Gemfile.lock
index 466b264e2f78..a42eaaac5f40 100644
--- a/pkgs/by-name/co/coltrane/Gemfile.lock
+++ b/pkgs/by-name/co/coltrane/Gemfile.lock
@@ -43,6 +43,7 @@ GEM
       concurrent-ruby (~> 1.0)
     logger (1.7.0)
     minitest (5.25.5)
+    ostruct (0.6.3)
     paint (2.3.0)
     securerandom (0.4.1)
     thor (1.1.0)
@@ -56,6 +57,7 @@ PLATFORMS
 
 DEPENDENCIES
   coltrane
+  ostruct
 
 BUNDLED WITH
    2.6.9
diff --git a/pkgs/by-name/co/coltrane/gemset.nix b/pkgs/by-name/co/coltrane/gemset.nix
index 909d1dda901e..b953c6cec813 100644
--- a/pkgs/by-name/co/coltrane/gemset.nix
+++ b/pkgs/by-name/co/coltrane/gemset.nix
@@ -204,6 +204,16 @@
     };
     version = "5.25.5";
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
   paint = {
     groups = [ "default" ];
     platforms = [ ];
