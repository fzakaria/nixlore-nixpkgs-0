From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] haste-client: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:35 +0000
Message-ID: <596139.patch.84c9154fa13e@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/84c9154fa13ea0ed2d2d01803fd7a22801902cdb
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/haste-client/Gemfile      |  1 +
 pkgs/by-name/ha/haste-client/Gemfile.lock |  2 ++
 pkgs/by-name/ha/haste-client/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/ha/haste-client/Gemfile b/pkgs/by-name/ha/haste-client/Gemfile
index 06dd69c0179e..f23e7971c309 100644
--- a/pkgs/by-name/ha/haste-client/Gemfile
+++ b/pkgs/by-name/ha/haste-client/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'haste'
+gem 'ostruct'
diff --git a/pkgs/by-name/ha/haste-client/Gemfile.lock b/pkgs/by-name/ha/haste-client/Gemfile.lock
index 3f395ed9ef82..b00f22bed3f6 100644
--- a/pkgs/by-name/ha/haste-client/Gemfile.lock
+++ b/pkgs/by-name/ha/haste-client/Gemfile.lock
@@ -8,12 +8,14 @@ GEM
       json
     json (2.5.1)
     multipart-post (2.1.1)
+    ostruct (0.6.3)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
   haste
+  ostruct
 
 BUNDLED WITH
    2.1.4
diff --git a/pkgs/by-name/ha/haste-client/gemset.nix b/pkgs/by-name/ha/haste-client/gemset.nix
index 91d95d217ffc..6d90738de8cd 100644
--- a/pkgs/by-name/ha/haste-client/gemset.nix
+++ b/pkgs/by-name/ha/haste-client/gemset.nix
@@ -650,4 +650,14 @@
     };
     version = "2.1.1";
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
