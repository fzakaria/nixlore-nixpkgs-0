From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jansson: 2.15.0 -> 2.15.1
Date: Wed, 08 Jul 2026 12:59:55 +0000
Message-ID: <539601.patch.e390d56d8c55@nixpkgs.nixlore.dev>
In-Reply-To: <539601@nixpkgs.nixlore.dev>
References: <539601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539601/commits/e390d56d8c551fedd188447181249507c87eacbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jansson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index 8b6f8b77da8e..4635ce2cfb9f 100644
--- a/pkgs/by-name/ja/jansson/package.nix
+++ b/pkgs/by-name/ja/jansson/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jansson";
-  version = "2.15.0";
+  version = "2.15.1";
 
   outputs = [
     "dev"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "akheron";
     repo = "jansson";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s7g1QvJjl9LsWw+VZsTQHCoEgw2Ad9+8V0b2NFml5rw=";
+    hash = "sha256-iOOZyrNlCbibT7qozH7B2RjAgG9yv+B2ldAaz8U6IhQ=";
   };
 
   nativeBuildInputs = [
