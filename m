From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dawarich: 1.14.2 -> 1.14.3
Date: Tue, 01 Sep 2026 17:10:08 +0000
Message-ID: <558854.patch.08ac5b5aef87@nixpkgs.nixlore.dev>
In-Reply-To: <558854@nixpkgs.nixlore.dev>
References: <558854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558854/commits/08ac5b5aef87b96674bcad55813d7c02cfeb06db
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dawarich/gemset.nix   | 47 ---------------------------
 pkgs/by-name/da/dawarich/sources.json |  4 +--
 2 files changed, 2 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index a8383908c3e8..14bbca690651 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -688,17 +688,6 @@
     };
     version = "11.3.1";
   };
-  database_consistency = {
-    dependencies = [ "activerecord" ];
-    groups = [ "development" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fs7nz3ckyplaxv28nv4xhjdj6fl4ih7jkfjnzgfgphkp5fy5anf";
-      type = "gem";
-    };
-    version = "3.0.5";
-  };
   date = {
     groups = [
       "default"
@@ -1162,32 +1151,6 @@
     };
     version = "1.4.2";
   };
-  gpx = {
-    dependencies = [
-      "csv"
-      "nokogiri"
-      "rake"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06p5wkyj6lcj01szv22g1jcx8qkkpc4cypj9hdmji9n9h5ipd8bq";
-      type = "gem";
-    };
-    version = "1.2.2";
-  };
-  groupdate = {
-    dependencies = [ "activesupport" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0405sjsqz2x62g5yghswbsm570xjh1j434p5867c70d9ijhhxy8n";
-      type = "gem";
-    };
-    version = "6.8.0";
-  };
   h3 = {
     dependencies = [
       "ffi"
@@ -3180,16 +3143,6 @@
     };
     version = "3.5.2";
   };
-  stackprof = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "014s1zxlxcw35shislar3y1i3mqa0c6gh3m21js14q1q5zharhjf";
-      type = "gem";
-    };
-    version = "0.2.28";
-  };
   stimulus-rails = {
     dependencies = [ "railties" ];
     groups = [ "default" ];
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 2c6237ad3a2f..c0d533a6a201 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.14.2",
-  "hash": "sha256-yS+cBRK7sqPtUODFyvKc36k4MtuHkHn3rAIhVHe9ANg=",
+  "version": "1.14.3",
+  "hash": "sha256-JbTPx4vxvpyPctADKV8eaMR439U6C/A5lFkdCS09xgU=",
   "npmHash": "sha256-WXwDi3K9s77+d/1lEOmUKeOZkcvUEsh8YnPztaqKHjk="
 }
