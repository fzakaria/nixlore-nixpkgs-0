From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: 1.7.20 -> 1.7.21
Date: Sat, 17 Oct 2026 06:15:07 +0000
Message-ID: <575140.patch.7c0d6cc68652@nixpkgs.nixlore.dev>
In-Reply-To: <575140@nixpkgs.nixlore.dev>
References: <575140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575140/commits/7c0d6cc68652c68ba7cb20b911c5c48465bf956b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index 5fb8c4553100..8d7e4c19749e 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (
     enterprise = fetchGristEnterprise {
       gristSrc = finalAttrs.src;
       inherit (finalAttrs) version;
-      hash = "sha256-fAi0qCfNPH+w51EmsaecS1y0aP4vx2kYK9hS5UQHIA8=";
+      hash = "sha256-m/kYML0Mk8AmoLQeKQ0TA1vcYZ7lukjyf/yQ8toy2ng=";
       offlineCacheHash = "sha256-oMLNZZolY9Wg4DwJyYPDL6K28aEyWcXS9ivnzCuYcS0=";
     };
 
@@ -66,14 +66,14 @@ stdenv.mkDerivation (
   in
   {
     pname = "grist-core";
-    version = "1.7.20";
+    version = "1.7.21";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "gristlabs";
       repo = "grist-core";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-umLdlxC0YBhhb17XMDVOeSNVJqkO9+DFwaHP3Sq3rWw=";
+      hash = "sha256-Hj96QRJx1O98UowuDw/iwViPnToUisWjx/m0ujIryAE=";
     };
 
     offlineCache = fetchYarnDeps {
