From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] hexapdf: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:36 +0000
Message-ID: <596139.patch.6da12bf900c6@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/6da12bf900c6cd3867d6b0ed845d30303ca89563
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/he/hexapdf/Gemfile      |  1 +
 pkgs/by-name/he/hexapdf/Gemfile.lock |  2 ++
 pkgs/by-name/he/hexapdf/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/he/hexapdf/Gemfile b/pkgs/by-name/he/hexapdf/Gemfile
index 93fe791ba3a3..bfb7e2d8752b 100644
--- a/pkgs/by-name/he/hexapdf/Gemfile
+++ b/pkgs/by-name/he/hexapdf/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'hexapdf'
+gem 'ostruct'
diff --git a/pkgs/by-name/he/hexapdf/Gemfile.lock b/pkgs/by-name/he/hexapdf/Gemfile.lock
index d5e52669afc8..5f8e46dc044e 100644
--- a/pkgs/by-name/he/hexapdf/Gemfile.lock
+++ b/pkgs/by-name/he/hexapdf/Gemfile.lock
@@ -8,12 +8,14 @@ GEM
       geom2d (~> 0.4, >= 0.4.1)
       openssl (>= 2.2.1)
     openssl (3.2.0)
+    ostruct (0.6.3)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
   hexapdf
+  ostruct
 
 BUNDLED WITH
    2.5.9
diff --git a/pkgs/by-name/he/hexapdf/gemset.nix b/pkgs/by-name/he/hexapdf/gemset.nix
index 257151ff854a..6e1d0a0fa6f1 100644
--- a/pkgs/by-name/he/hexapdf/gemset.nix
+++ b/pkgs/by-name/he/hexapdf/gemset.nix
@@ -44,4 +44,14 @@
     };
     version = "3.2.0";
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
