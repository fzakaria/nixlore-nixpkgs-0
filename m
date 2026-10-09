From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch-dashboards: 3.8.0 -> 3.9.0
Date: Fri, 09 Oct 2026 14:59:40 +0000
Message-ID: <572158.patch.3e694b224f01@nixpkgs.nixlore.dev>
In-Reply-To: <572158@nixpkgs.nixlore.dev>
References: <572158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572158/commits/3e694b224f01179f3ffe966e4a44ad41a30937e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
