From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mongodb: 2.5.7 -> 2.5.9
Date: Thu, 26 Nov 2026 13:52:17 +0000
Message-ID: <593644.patch.93b648dc4349@nixpkgs.nixlore.dev>
In-Reply-To: <593644@nixpkgs.nixlore.dev>
References: <593644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593644/commits/93b648dc43493e8b001c61a3a6e97b018235c0f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 404d54e0045128dd3d64cda865505016f4835481)
---
 pkgs/development/php-packages/mongodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
index 000d897ab5b7..4129bf3bc0c3 100644
--- a/pkgs/development/php-packages/mongodb/default.nix
+++ b/pkgs/development/php-packages/mongodb/default.nix
@@ -15,13 +15,13 @@
 
 buildPecl (finalAttrs: {
   pname = "mongodb";
-  version = "2.5.7";
+  version = "2.5.9";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-php-driver";
     tag = finalAttrs.version;
-    hash = "sha256-aRn8CxV1P2xlH1qQjGEvuhLqVv1qYB9T88Vh3FpTd5A=";
+    hash = "sha256-vaM7p2ATwkT3Myna7EqswX1ANMoY3BO+kv2EB4FoLAQ=";
     fetchSubmodules = true;
   };
 
