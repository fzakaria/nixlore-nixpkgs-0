From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-nginx: 0.5.0 -> 0.5.1
Date: Fri, 20 Mar 2026 12:07:20 +0000
Message-ID: <501610.patch.f6d18f45600c@nixpkgs.nixlore.dev>
In-Reply-To: <501610@nixpkgs.nixlore.dev>
References: <501610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501610/commits/f6d18f45600c24cf9febe4811260f9ea4c6fc973
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-nginx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coc-nginx/package.nix b/pkgs/by-name/co/coc-nginx/package.nix
index 0e199256f13d..69d41c3bf145 100644
--- a/pkgs/by-name/co/coc-nginx/package.nix
+++ b/pkgs/by-name/co/coc-nginx/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-nginx";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "yaegassy";
     repo = "coc-nginx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9dca1YUQZCbzmGe+9qVJABCWZCGUUZDvtznMQEP/CCQ=";
+    hash = "sha256-J2Xt09bF8jdeVC739vxaEfJh5kUfU4mB7gnSHVNQrro=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
