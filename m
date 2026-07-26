From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] periphery: 3.7.4 -> 3.8.0
Date: Sun, 26 Jul 2026 12:44:19 +0000
Message-ID: <545939.patch.e285ef649bdc@nixpkgs.nixlore.dev>
In-Reply-To: <545939@nixpkgs.nixlore.dev>
References: <545939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545939/commits/e285ef649bdc80a3747aafc8973e0f8914cf7e1f
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/peripheryapp/periphery/compare/3.7.4...3.8.0

Changelog: https://github.com/peripheryapp/periphery/releases/tag/3.8.0
---
 pkgs/by-name/pe/periphery/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/periphery/package.nix b/pkgs/by-name/pe/periphery/package.nix
index 03a52e404ca1..4683d45287dc 100644
--- a/pkgs/by-name/pe/periphery/package.nix
+++ b/pkgs/by-name/pe/periphery/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "periphery";
-  version = "3.7.4";
+  version = "3.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/peripheryapp/periphery/releases/download/${finalAttrs.version}/periphery-${finalAttrs.version}.zip";
-    hash = "sha256-p40+MvqHczG3iuWU+l0uOS96Zkxv/p88CBhs90b3168=";
+    hash = "sha256-WyuSYzFFUesHSmvZUa8Iw6f5BECKFJ0PVBylcq2uxz8=";
     stripRoot = false;
   };
 
