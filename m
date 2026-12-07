From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mongodb: 2.5.9 -> 2.5.10
Date: Mon, 07 Dec 2026 15:09:26 +0000
Message-ID: <598797.patch.8039b4163ebb@nixpkgs.nixlore.dev>
In-Reply-To: <598797@nixpkgs.nixlore.dev>
References: <598797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598797/commits/8039b4163ebbbf33c30965a029603ffdac6de360
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 044b7a791ca50ab40c7b7b49883df4e22d83f4ae)
---
 pkgs/development/php-packages/mongodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
index 4129bf3bc0c3..e02e46fe6476 100644
--- a/pkgs/development/php-packages/mongodb/default.nix
+++ b/pkgs/development/php-packages/mongodb/default.nix
@@ -15,13 +15,13 @@
 
 buildPecl (finalAttrs: {
   pname = "mongodb";
-  version = "2.5.9";
+  version = "2.5.10";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-php-driver";
     tag = finalAttrs.version;
-    hash = "sha256-vaM7p2ATwkT3Myna7EqswX1ANMoY3BO+kv2EB4FoLAQ=";
+    hash = "sha256-zFvoJuPhkxOHsecXjNKWg53uNgRMtZDCbRMCBC/l28Q=";
     fetchSubmodules = true;
   };
 
