From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] rectangle: 0.93 -> 0.94
Date: Sun, 15 Mar 2026 17:05:06 +0000
Message-ID: <500139.patch.a50d3eb48887@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/a50d3eb4888766cc9976358e45d8d8e5a033df02
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rxhanson/Rectangle/releases/tag/v0.94
(cherry picked from commit eb87c2067e1654459f8af910ce90b17c1e28f36e)
---
 pkgs/by-name/re/rectangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 7fa6596a571f..20aaf3abe6e5 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rectangle";
-  version = "0.93";
+  version = "0.94";
 
   src = fetchurl {
     url = "https://github.com/rxhanson/Rectangle/releases/download/v${finalAttrs.version}/Rectangle${finalAttrs.version}.dmg";
-    hash = "sha256-hIgXUm8/e9Qfc8zilVglI/97tHRu1kcjV1ZZV08pinY=";
+    hash = "sha256-XeM+Mu59tW8uGiAGBOroMUggqPGK/XuN7doT4dfQdxQ=";
   };
 
   sourceRoot = ".";
