From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] hue-cli: update json dependency
Date: Sat, 03 Jan 2026 20:22:14 +0000
Message-ID: <476689.patch.b8bfbda0751f@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/b8bfbda0751f6b52f9370e54bd98b85b0e4b2c9b
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2020-10663.

(cherry picked from commit 1ad048fee305282fc177de2bb825fb65283de0cf)
---
 pkgs/by-name/hu/hue-cli/Gemfile.lock | 4 ++--
 pkgs/by-name/hu/hue-cli/gemset.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hu/hue-cli/Gemfile.lock b/pkgs/by-name/hu/hue-cli/Gemfile.lock
index 0600d6b7eca6..9a17d23c22f7 100644
--- a/pkgs/by-name/hu/hue-cli/Gemfile.lock
+++ b/pkgs/by-name/hu/hue-cli/Gemfile.lock
@@ -6,7 +6,7 @@ GEM
       json
     hue-lib (0.7.4)
       json
-    json (2.2.0)
+    json (2.16.0)
 
 PLATFORMS
   ruby
@@ -15,4 +15,4 @@ DEPENDENCIES
   hue-cli
 
 BUNDLED WITH
-   2.1.4
+   2.6.6
diff --git a/pkgs/by-name/hu/hue-cli/gemset.nix b/pkgs/by-name/hu/hue-cli/gemset.nix
index 13dfba9bf576..e1cf73040ee9 100644
--- a/pkgs/by-name/hu/hue-cli/gemset.nix
+++ b/pkgs/by-name/hu/hue-cli/gemset.nix
@@ -29,9 +29,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sx97bm9by389rbzv8r1f43h06xcz8vwi3h5jv074gvparql7lcx";
+      sha256 = "098m3q2jrx4xbf0knrbmflsynmmb5x9q9b0bzpmj7jmm1cr30mna";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.16.0";
   };
 }
