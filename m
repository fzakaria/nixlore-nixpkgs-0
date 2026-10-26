From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] romm: 5.2.0 -> 5.4.1
Date: Mon, 26 Oct 2026 19:01:52 +0000
Message-ID: <579349.patch.38f37e0a5c41@nixpkgs.nixlore.dev>
In-Reply-To: <579349@nixpkgs.nixlore.dev>
References: <579349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579349/commits/38f37e0a5c41d1aad26224f00b8b379e8ccaffdf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b43310fab7f5691ec11ddbed3adabc3abaa37372)
---
 pkgs/by-name/ro/romm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index b877fa38cacd..61ad5bc813a6 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -18,13 +18,13 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "romm";
-    version = "5.2.0";
+    version = "5.4.1";
 
     src = fetchFromGitHub {
       owner = "rommapp";
       repo = "romm";
       tag = finalAttrs.version;
-      hash = "sha256-ixRgaDnyHzHWJjvC5yB6pD88aUgwtnkF6H7snAFODrE=";
+      hash = "sha256-9go8Y4rmcrM2wTx8JwiIiR+WKltl1IlaKIVnZ6zzbYM=";
     };
 
     __structuredAttrs = true;
@@ -155,7 +155,7 @@ stdenvNoCC.mkDerivation (
         inherit (finalAttrs) version;
         src = "${finalAttrs.src}/frontend";
 
-        npmDepsHash = "sha256-k3MYizMevOfYJGRlu650bx1ERUkMBYdvg/JctmdwATo=";
+        npmDepsHash = "sha256-VvFiIZZo2yeWkP3Sa9zvvaoikCnLb9iLti76JBXg9aU=";
         npmFlags = [ "--ignore-scripts" ];
         makeCacheWritable = true;
 
