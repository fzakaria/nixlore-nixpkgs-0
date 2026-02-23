From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] puppet-lint: 4.3.0 -> 5.1.1
Date: Mon, 23 Feb 2026 18:41:47 +0000
Message-ID: <493405.patch.73eb91c7e1f0@nixpkgs.nixlore.dev>
In-Reply-To: <493405@nixpkgs.nixlore.dev>
References: <493405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493405/commits/73eb91c7e1f0689614958742bfeeb7ad34289f7e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/puppetlabs/puppet-lint/blob/main/CHANGELOG.md
---
 pkgs/by-name/pu/puppet-lint/Gemfile.lock | 4 ++--
 pkgs/by-name/pu/puppet-lint/gemset.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/puppet-lint/Gemfile.lock b/pkgs/by-name/pu/puppet-lint/Gemfile.lock
index e9b1610b37a7..e898cc60b627 100644
--- a/pkgs/by-name/pu/puppet-lint/Gemfile.lock
+++ b/pkgs/by-name/pu/puppet-lint/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    puppet-lint (4.3.0)
+    puppet-lint (5.1.1)
 
 PLATFORMS
   ruby
@@ -10,4 +10,4 @@ DEPENDENCIES
   puppet-lint
 
 BUNDLED WITH
-   2.6.9
+   2.7.2
diff --git a/pkgs/by-name/pu/puppet-lint/gemset.nix b/pkgs/by-name/pu/puppet-lint/gemset.nix
index 86ef0aa1f3f6..56cd5d7168ea 100644
--- a/pkgs/by-name/pu/puppet-lint/gemset.nix
+++ b/pkgs/by-name/pu/puppet-lint/gemset.nix
@@ -4,9 +4,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lbr7smgx3k48zxrsp4kkkpwfgr6q2mjyz0bz5r14j0in5j5j3xa";
+      sha256 = "11j46i4bankyvmknl69pqz15ysrd8l6nwhbl77lslrswx7dlwxqy";
       type = "gem";
     };
-    version = "4.3.0";
+    version = "5.1.1";
   };
 }
