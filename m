From: =?utf-8?q?Pablo_G=C3=B3mez?= <pablogomez@pablogomez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/84] make use of makeBinaryWrapper instead of makeWrapper
Date: Mon, 11 Aug 2025 07:14:53 +0000
Message-ID: <432727.patch.8357874858e0@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/8357874858e054d67da59422fcf6de558d861315
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 450577febab8..7591ffd1dab6 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -111,7 +111,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     bun
-    makeWrapper
+    makeBinaryWrapper
     models-dev
   ];
 
