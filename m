From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opensearch-dashboards: 3.8.0 -> 3.9.0
Date: Sat, 10 Oct 2026 18:14:50 +0000
Message-ID: <572568.patch.e584428a12d7@nixpkgs.nixlore.dev>
In-Reply-To: <572568@nixpkgs.nixlore.dev>
References: <572568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572568/commits/e584428a12d71d324d202a41e12a0f9de795a64c
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e694b224f01179f3ffe966e4a44ad41a30937e4)
---
 pkgs/by-name/op/opensearch-dashboards/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opensearch-dashboards/package.nix b/pkgs/by-name/op/opensearch-dashboards/package.nix
index f26797ee37a0..9b2ad191cffd 100644
--- a/pkgs/by-name/op/opensearch-dashboards/package.nix
+++ b/pkgs/by-name/op/opensearch-dashboards/package.nix
@@ -22,7 +22,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensearch-dashboards";
-  version = "3.8.0";
+  version = "3.9.0";
 
   src =
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
@@ -51,11 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "aarch64-linux" = fetchurl {
         url = "https://artifacts.opensearch.org/releases/bundle/opensearch-dashboards/${finalAttrs.version}/opensearch-dashboards-${finalAttrs.version}-linux-arm64.tar.gz";
-        hash = "sha256-J6n9u0LmjxCHGELZWnRreHmpre0YYKNsIu+yWOpLmFs=";
+        hash = "sha256-9lC+Swdbc2gP4rvnEcv1hFj2mULxQynqJjzJOkTRd68=";
       };
       "x86_64-linux" = fetchurl {
         url = "https://artifacts.opensearch.org/releases/bundle/opensearch-dashboards/${finalAttrs.version}/opensearch-dashboards-${finalAttrs.version}-linux-x64.tar.gz";
-        hash = "sha256-cN9Zd4e1qLt4o7by8i4Xv5VoNTzQ7uh6OPND+s/kqyw=";
+        hash = "sha256-qe4TsBbkPZflLqWWnk7a+nXHtkQm9IVGb8EBWC/s+sg=";
       };
     };
     updateScript = writeShellScript "update-opensearch-dashboards" ''
