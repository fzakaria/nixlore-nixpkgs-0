From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] puppet-lint: 4.2.4 -> 4.3.0
Date: Sat, 02 Aug 2025 11:08:20 +0000
Message-ID: <430345.patch.109080c17c5a@nixpkgs.nixlore.dev>
In-Reply-To: <430345@nixpkgs.nixlore.dev>
References: <430345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430345/commits/109080c17c5a2420818f3db4a6eb7cdd1c358f0c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/puppetlabs/puppet-lint/compare/v4.2.4...v4.3.0
Release: https://github.com/puppetlabs/puppet-lint/releases/tag/v4.3.0
---
 pkgs/by-name/pu/puppet-lint/Gemfile.lock | 4 ++--
 pkgs/by-name/pu/puppet-lint/gemset.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/puppet-lint/Gemfile.lock b/pkgs/by-name/pu/puppet-lint/Gemfile.lock
index 61842458aa5b..e9b1610b37a7 100644
--- a/pkgs/by-name/pu/puppet-lint/Gemfile.lock
+++ b/pkgs/by-name/pu/puppet-lint/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    puppet-lint (4.2.4)
+    puppet-lint (4.3.0)
 
 PLATFORMS
   ruby
@@ -10,4 +10,4 @@ DEPENDENCIES
   puppet-lint
 
 BUNDLED WITH
-   2.5.6
+   2.6.9
diff --git a/pkgs/by-name/pu/puppet-lint/gemset.nix b/pkgs/by-name/pu/puppet-lint/gemset.nix
index 9a30ccf7c232..86ef0aa1f3f6 100644
--- a/pkgs/by-name/pu/puppet-lint/gemset.nix
+++ b/pkgs/by-name/pu/puppet-lint/gemset.nix
@@ -4,9 +4,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n2pffwxj1n33hc7aw74g6a4gn5v7rawcs7rglidbdq1g4kzd829";
+      sha256 = "1lbr7smgx3k48zxrsp4kkkpwfgr6q2mjyz0bz5r14j0in5j5j3xa";
       type = "gem";
     };
-    version = "4.2.4";
+    version = "4.3.0";
   };
 }
