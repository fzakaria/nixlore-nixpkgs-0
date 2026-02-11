From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chef-cli: add missing syslog gem
Date: Wed, 11 Feb 2026 23:12:29 +0000
Message-ID: <489573.patch.88e17999f69b@nixpkgs.nixlore.dev>
In-Reply-To: <489573@nixpkgs.nixlore.dev>
References: <489573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489573/commits/88e17999f69ba3fa0275c1344d568de83c23cacc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chef-cli/Gemfile      | 2 ++
 pkgs/by-name/ch/chef-cli/Gemfile.lock | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chef-cli/Gemfile b/pkgs/by-name/ch/chef-cli/Gemfile
index 2b0f5743e5a0..9d9dddba2504 100644
--- a/pkgs/by-name/ch/chef-cli/Gemfile
+++ b/pkgs/by-name/ch/chef-cli/Gemfile
@@ -1,2 +1,4 @@
 source 'https://rubygems.org'
 gem "chef-cli"
+
+gem "syslog", "~> 0.4.0"
diff --git a/pkgs/by-name/ch/chef-cli/Gemfile.lock b/pkgs/by-name/ch/chef-cli/Gemfile.lock
index 47c3a142e1c6..9112b45be4f2 100644
--- a/pkgs/by-name/ch/chef-cli/Gemfile.lock
+++ b/pkgs/by-name/ch/chef-cli/Gemfile.lock
@@ -321,6 +321,8 @@ GEM
       unicode-display_width (>= 1.5, < 3.0)
       unicode_utils (~> 1.4)
     strings-ansi (0.2.0)
+    syslog (0.4.0)
+      logger
     syslog-logger (1.6.8)
     thor (1.2.2)
     time (0.4.1)
@@ -378,6 +380,7 @@ PLATFORMS
 
 DEPENDENCIES
   chef-cli
+  syslog (~> 0.4.0)
 
 BUNDLED WITH
-   2.6.6
+   2.7.2
