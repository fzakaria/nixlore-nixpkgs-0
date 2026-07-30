From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] collada-dom: 2.5.3 -> 2.5.4
Date: Thu, 30 Jul 2026 15:31:58 +0000
Message-ID: <547434.patch.5ea859f95cbe@nixpkgs.nixlore.dev>
In-Reply-To: <547434@nixpkgs.nixlore.dev>
References: <547434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547434/commits/5ea859f95cbed2592f43af9279f715b8ef6bde82
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Gepetto/collada-dom/compare/v2.5.3...v2.5.4

Changelog: https://github.com/Gepetto/collada-dom/releases/tag/v2.5.4
---
 pkgs/by-name/co/collada-dom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index af9b80b6875f..b4e8ac23cdab 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collada-dom";
-  version = "2.5.3";
+  version = "2.5.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Gepetto";
     repo = "collada-dom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vkbQvgY1ISOhbDeEmLuOWRfwQsOZRffUi3tpT/G33KY=";
+    hash = "sha256-6V1Ew1YWybgqt0dikNdXwK+4D1odgVN/7NvaikjRqE4=";
   };
 
   postInstall = ''
