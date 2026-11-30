From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: 1.23.0 -> 1.24.0
Date: Mon, 30 Nov 2026 17:24:12 +0000
Message-ID: <595679.patch.183023bb95a2@nixpkgs.nixlore.dev>
In-Reply-To: <595679@nixpkgs.nixlore.dev>
References: <595679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595679/commits/183023bb95a2ce3ab8c57c5d7032dd9bf0f15609
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Freika/dawarich/releases/tag/1.24.0
---
 pkgs/by-name/da/dawarich/gemset.nix   | 15 +++++++++++++++
 pkgs/by-name/da/dawarich/sources.json |  4 ++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index 8e16b0f22810..d24731d972d0 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -1968,6 +1968,21 @@
     };
     version = "2.2.0";
   };
+  parallel_tests = {
+    dependencies = [ "parallel" ];
+    groups = [
+      "development"
+      "staging"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1y4q7wikjyqhy785a0dcdq734y5hnf6260ri4d7ybvzy7j3njcar";
+      type = "gem";
+    };
+    version = "5.9.0";
+  };
   parser = {
     dependencies = [
       "ast"
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index bfa3b3c8d4de..671a8e0aeb81 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.23.0",
-  "hash": "sha256-5uM/s2i1i2ZlXZhMS/2S0m7OqZfeIrj1j7e+QoM7fhM=",
+  "version": "1.24.0",
+  "hash": "sha256-b906XfhCV563gOaUuGn31NaaLkY7MaOoHKC4Kf+b4n8=",
   "npmHash": "sha256-6UEB+hAHELI5c3Yqq1P/qCyw9Lv8QBGNX+PCnOBm7A8="
 }
