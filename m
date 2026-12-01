From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] cddlc: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:29 +0000
Message-ID: <596139.patch.96ec1212ca9e@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/96ec1212ca9e0e405943cea2083e7b0cfb1264b0
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cd/cddlc/Gemfile      |  1 +
 pkgs/by-name/cd/cddlc/Gemfile.lock |  2 ++
 pkgs/by-name/cd/cddlc/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/cd/cddlc/Gemfile b/pkgs/by-name/cd/cddlc/Gemfile
index 3cc0760bb2fc..994bbb76ace1 100644
--- a/pkgs/by-name/cd/cddlc/Gemfile
+++ b/pkgs/by-name/cd/cddlc/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'cddlc'
+gem 'ostruct'
diff --git a/pkgs/by-name/cd/cddlc/Gemfile.lock b/pkgs/by-name/cd/cddlc/Gemfile.lock
index c3555056711f..a8573ae6bb6f 100644
--- a/pkgs/by-name/cd/cddlc/Gemfile.lock
+++ b/pkgs/by-name/cd/cddlc/Gemfile.lock
@@ -5,6 +5,7 @@ GEM
       neatjson (~> 0.10)
       treetop (~> 1)
     neatjson (0.10.5)
+    ostruct (0.6.3)
     polyglot (0.3.5)
     treetop (1.6.14)
       polyglot (~> 0.3)
@@ -14,6 +15,7 @@ PLATFORMS
 
 DEPENDENCIES
   cddlc
+  ostruct
 
 BUNDLED WITH
    2.6.9
diff --git a/pkgs/by-name/cd/cddlc/gemset.nix b/pkgs/by-name/cd/cddlc/gemset.nix
index 997b4c7cabcf..85d10f440f4c 100644
--- a/pkgs/by-name/cd/cddlc/gemset.nix
+++ b/pkgs/by-name/cd/cddlc/gemset.nix
@@ -23,6 +23,16 @@
     };
     version = "0.10.5";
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
   polyglot = {
     groups = [ "default" ];
     platforms = [ ];
