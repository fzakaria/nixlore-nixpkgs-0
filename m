From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlmarkdown: 1.5.2 -> 1.5.4
Date: Mon, 21 Sep 2026 17:33:01 +0000
Message-ID: <565613.patch.0ec1cf5bc76f@nixpkgs.nixlore.dev>
In-Reply-To: <565613@nixpkgs.nixlore.dev>
References: <565613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565613/commits/0ec1cf5bc76f7c5e306e184fb36ef07bd62ad3a0
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sbarex/QLMarkdown/releases/tag/1.5.4
Diff: https://github.com/sbarex/QLMarkdown/compare/1.5.2...1.5.4
---
 pkgs/by-name/ql/qlmarkdown/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlmarkdown/package.nix b/pkgs/by-name/ql/qlmarkdown/package.nix
index 845a0e81a651..d0ae8e182b6c 100644
--- a/pkgs/by-name/ql/qlmarkdown/package.nix
+++ b/pkgs/by-name/ql/qlmarkdown/package.nix
@@ -7,14 +7,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "qlmarkdown";
-  version = "1.5.2";
+  version = "1.5.4";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/sbarex/QLMarkdown/releases/download/${finalAttrs.version}/QLMarkdown.zip";
-    hash = "sha256-duQwlY87yWKn5RXEaPqZz8oICIsHid8m1i5V7+5bIf4=";
+    hash = "sha256-Ve/SuGss/z4A4c/EjhlP0yPrUfbPF9XaspFZad+fW8k=";
     stripRoot = false;
   };
 
