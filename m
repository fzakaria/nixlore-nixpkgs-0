From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpsxdec: 2.0 -> 2.1
Date: Sun, 17 May 2026 20:36:04 +0000
Message-ID: <521366.patch.92613e4eca47@nixpkgs.nixlore.dev>
In-Reply-To: <521366@nixpkgs.nixlore.dev>
References: <521366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521366/commits/92613e4eca475e7995a7c48c776664b36e0bbb21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpsxdec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jp/jpsxdec/package.nix b/pkgs/by-name/jp/jpsxdec/package.nix
index be0543651ae7..549d8ddef873 100644
--- a/pkgs/by-name/jp/jpsxdec/package.nix
+++ b/pkgs/by-name/jp/jpsxdec/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jpsxdec";
-  version = "2.0";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "m35";
     repo = "jpsxdec";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PZOc5mpnUiUyydWyfZjWuPG4w+tRd6WLJ6YQMqu/95I=";
+    hash = "sha256-X55/FKfPLSwl7veB0LOmXeFEh5zJ10zKdTbCUnnyB5g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/jpsxdec";
