From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.openswoole: 26.11.0 -> 26.11.1
Date: Wed, 25 Nov 2026 11:31:35 +0000
Message-ID: <593001.patch.bd7a2593023f@nixpkgs.nixlore.dev>
In-Reply-To: <593001@nixpkgs.nixlore.dev>
References: <593001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593001/commits/bd7a2593023f19da50146abd119e369196277ce9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98dac7b30ea66f507ddbdfccd3ab879e4ae864ab)
---
 pkgs/development/php-packages/openswoole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
index be0cafc2f480..5d74d11b2093 100644
--- a/pkgs/development/php-packages/openswoole/default.nix
+++ b/pkgs/development/php-packages/openswoole/default.nix
@@ -10,13 +10,13 @@
 
 buildPecl (finalAttrs: {
   pname = "openswoole";
-  version = "26.11.0";
+  version = "26.11.1";
 
   src = fetchFromGitHub {
     owner = "openswoole";
     repo = "swoole-src";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EGCAqlgFRVGBYNXxwK9qPFC4OcgUX/9hYSNyAX2CjLM=";
+    hash = "sha256-yRJ4izIVz/pgtWUsINb1tpzhMth4B+fNVnLfwb1dkiQ=";
   };
 
   buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ valgrind ];
