From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlmarkdown: 1.5.4 -> 1.5.7
Date: Thu, 08 Oct 2026 13:55:22 +0000
Message-ID: <571735.patch.a45adcfd5134@nixpkgs.nixlore.dev>
In-Reply-To: <571735@nixpkgs.nixlore.dev>
References: <571735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571735/commits/a45adcfd5134124fe3226d3dd5017a537f96b26e
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sbarex/QLMarkdown/releases/tag/1.5.7
Diff: https://github.com/sbarex/QLMarkdown/compare/1.5.4...1.5.7
---
 pkgs/by-name/ql/qlmarkdown/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlmarkdown/package.nix b/pkgs/by-name/ql/qlmarkdown/package.nix
index d0ae8e182b6c..673460913942 100644
--- a/pkgs/by-name/ql/qlmarkdown/package.nix
+++ b/pkgs/by-name/ql/qlmarkdown/package.nix
@@ -7,14 +7,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "qlmarkdown";
-  version = "1.5.4";
+  version = "1.5.7";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/sbarex/QLMarkdown/releases/download/${finalAttrs.version}/QLMarkdown.zip";
-    hash = "sha256-Ve/SuGss/z4A4c/EjhlP0yPrUfbPF9XaspFZad+fW8k=";
+    hash = "sha256-SdKDN5PorVBXYJGGngM0pa1Huh49AnDeu4RzH/Rjv5k=";
     stripRoot = false;
   };
 
