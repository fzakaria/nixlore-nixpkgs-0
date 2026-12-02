From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: 1.7.22 -> 1.7.23
Date: Wed, 02 Dec 2026 11:31:48 +0000
Message-ID: <596563.patch.167554994cc4@nixpkgs.nixlore.dev>
In-Reply-To: <596563@nixpkgs.nixlore.dev>
References: <596563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596563/commits/167554994cc4e62f05f1225ee3f8fe68196e8f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index c135e89644c2..51c06a5a92e5 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation (
     enterprise = fetchGristEnterprise {
       gristSrc = finalAttrs.src;
       inherit (finalAttrs) version;
-      hash = "sha256-gwyibFVY9hq1BiTdye9cNPI8tTcUWzLilZx8P4UoTPo=";
-      offlineCacheHash = "sha256-+MOAmVobPfipN0eAufImSKKYlLzOSI3cPc0mB3SZDkM=";
+      hash = "sha256-Gr//iYXVGoOetku0PDrWgAKLnukJ6yT3PbyTBUn0hWQ=";
+      offlineCacheHash = "sha256-1NSnJN84E0iQId4db1sZDVARX9gjpacFSQpSoGRAtFA=";
     };
 
     pythonEnv = python3.withPackages (
@@ -66,19 +66,19 @@ stdenv.mkDerivation (
   in
   {
     pname = "grist-core";
-    version = "1.7.22";
+    version = "1.7.23";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "gristlabs";
       repo = "grist-core";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-11kw/nNewH5fgTnMdBl3/J2WjrpGjbIdvMSFIabV58M=";
+      hash = "sha256-5kEk3MDoDtieEWCQtoNOv0z4eUYsaFGAvXk7NUj+BWk=";
     };
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${finalAttrs.src}/yarn.lock";
-      hash = "sha256-4qCYzVG5vqG92xH8e11VxF1onNK/PbsRKqvYrIBgafE=";
+      hash = "sha256-XnThqChk4aUi6/YYKAT1qT2cv9fOrrTLxuiSJwSMyqI=";
     };
 
     env = {
