From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlclient: 4.19.0 -> 4.20.0
Date: Sun, 22 Mar 2026 23:38:16 +0000
Message-ID: <502345.patch.f8072c24ba51@nixpkgs.nixlore.dev>
In-Reply-To: <502345@nixpkgs.nixlore.dev>
References: <502345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502345/commits/f8072c24ba5188f22d8471c4542afe0c0c8e02f5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
index 489fefcee246..b540ddf9f134 100644
--- a/pkgs/by-name/tl/tlclient/package.nix
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -10,8 +10,8 @@
 }:
 
 let
-  version = "4.19.0";
-  buildNum = "4005";
+  version = "4.20.0";
+  buildNum = "4284";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlclient";
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.cendio.com/downloads/clients/tl-${finalAttrs.version}-client-linux-dynamic-x86_64.tar.gz";
-    hash = "sha256-shlhu0m+TPgw3ndR70QdJ6Z0AyJdI/xmHJv+ZbFVokE=";
+    hash = "sha256-iq1OUFyMZwYWqEI57zSwj1RDh5OZ8qNu8knpe6Hbdeo=";
   };
 
   nativeBuildInputs = [
