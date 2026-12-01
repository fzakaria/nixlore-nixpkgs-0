From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] drake: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:32 +0000
Message-ID: <596139.patch.c76e60fab06d@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/c76e60fab06d6c827c5ac1e297bc5e8b1343445d
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dr/drake/Gemfile      |  1 +
 pkgs/by-name/dr/drake/Gemfile.lock |  2 ++
 pkgs/by-name/dr/drake/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/dr/drake/Gemfile b/pkgs/by-name/dr/drake/Gemfile
index ddb13a65c165..3c36d3894259 100644
--- a/pkgs/by-name/dr/drake/Gemfile
+++ b/pkgs/by-name/dr/drake/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'drake'
+gem 'ostruct'
diff --git a/pkgs/by-name/dr/drake/Gemfile.lock b/pkgs/by-name/dr/drake/Gemfile.lock
index 466133010e04..49677cf3d49c 100644
--- a/pkgs/by-name/dr/drake/Gemfile.lock
+++ b/pkgs/by-name/dr/drake/Gemfile.lock
@@ -4,12 +4,14 @@ GEM
     comp_tree (1.1.3)
     drake (0.9.2.0.3.1)
       comp_tree (>= 1.1.3)
+    ostruct (0.6.3)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
   drake
+  ostruct
 
 BUNDLED WITH
    2.1.4
diff --git a/pkgs/by-name/dr/drake/gemset.nix b/pkgs/by-name/dr/drake/gemset.nix
index b31a295137bf..feee10061822 100644
--- a/pkgs/by-name/dr/drake/gemset.nix
+++ b/pkgs/by-name/dr/drake/gemset.nix
@@ -20,4 +20,14 @@
     };
     version = "0.9.2.0.3.1";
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
