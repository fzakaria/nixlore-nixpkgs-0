From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.maxminddb: 1.14.0 -> 1.15.0
Date: Sat, 28 Nov 2026 12:03:11 +0000
Message-ID: <594552.patch.c1cb797ea5ee@nixpkgs.nixlore.dev>
In-Reply-To: <594552@nixpkgs.nixlore.dev>
References: <594552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594552/commits/c1cb797ea5eef846c71097bb9e73ed892838eb68
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81d2d07ef07b48454b83a86fa9f62caf39ee057b)
---
 pkgs/development/php-packages/maxminddb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/maxminddb/default.nix b/pkgs/development/php-packages/maxminddb/default.nix
index e673e3b8ee95..d918df93bb5d 100644
--- a/pkgs/development/php-packages/maxminddb/default.nix
+++ b/pkgs/development/php-packages/maxminddb/default.nix
@@ -7,13 +7,13 @@
 
 buildPecl (finalAttrs: {
   pname = "maxminddb";
-  version = "1.14.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "maxmind";
     repo = "MaxMind-DB-Reader-php";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2ooq36ylpS+RchgyLc1N+q20ona+j8Rsg27vGSRni5I=";
+    hash = "sha256-JkdtBKpxxaynAlQ9g0/unQ4w1RbLFuR8c6qQyOZV2Rg=";
   };
 
   prePatch = ''
