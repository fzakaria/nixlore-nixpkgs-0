From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mongodb: 2.5.9 -> 2.5.10
Date: Sun, 06 Dec 2026 11:16:29 +0000
Message-ID: <598281.patch.044b7a791ca5@nixpkgs.nixlore.dev>
In-Reply-To: <598281@nixpkgs.nixlore.dev>
References: <598281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598281/commits/044b7a791ca50ab40c7b7b49883df4e22d83f4ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
