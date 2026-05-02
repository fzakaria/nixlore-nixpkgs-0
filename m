From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] grist-core: 1.7.21 -> 1.7.22
Date: Sat, 02 May 2026 12:15:10 +0000
Message-ID: <515858.patch.8cf654af9794@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/8cf654af97948daa6912360851f0c4ccd465ccf2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index b24574d66380..c135e89644c2 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation (
     enterprise = fetchGristEnterprise {
       gristSrc = finalAttrs.src;
       inherit (finalAttrs) version;
-      hash = "sha256-m/kYML0Mk8AmoLQeKQ0TA1vcYZ7lukjyf/yQ8toy2ng=";
-      offlineCacheHash = "sha256-oMLNZZolY9Wg4DwJyYPDL6K28aEyWcXS9ivnzCuYcS0=";
+      hash = "sha256-gwyibFVY9hq1BiTdye9cNPI8tTcUWzLilZx8P4UoTPo=";
+      offlineCacheHash = "sha256-+MOAmVobPfipN0eAufImSKKYlLzOSI3cPc0mB3SZDkM=";
     };
 
     pythonEnv = python3.withPackages (
@@ -66,19 +66,19 @@ stdenv.mkDerivation (
   in
   {
     pname = "grist-core";
-    version = "1.7.21";
+    version = "1.7.22";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "gristlabs";
       repo = "grist-core";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-Hj96QRJx1O98UowuDw/iwViPnToUisWjx/m0ujIryAE=";
+      hash = "sha256-11kw/nNewH5fgTnMdBl3/J2WjrpGjbIdvMSFIabV58M=";
     };
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${finalAttrs.src}/yarn.lock";
-      hash = "sha256-o3hsHfgq1/14j0O13mjJ4a+dpwQ9kXkDnNOHsEhCroM=";
+      hash = "sha256-4qCYzVG5vqG92xH8e11VxF1onNK/PbsRKqvYrIBgafE=";
     };
 
     env = {
