From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: 5.1.0 -> 6.0.0
Date: Sat, 03 Jan 2026 15:11:49 +0000
Message-ID: <476623.patch.ab4d4e0e1e70@nixpkgs.nixlore.dev>
In-Reply-To: <476623@nixpkgs.nixlore.dev>
References: <476623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476623/commits/ab4d4e0e1e70ce6de779b10e11b9f21a90c6bd3a
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listmonk/frontend.nix | 2 +-
 pkgs/by-name/li/listmonk/package.nix  | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/listmonk/frontend.nix b/pkgs/by-name/li/listmonk/frontend.nix
index 53edf18c3608..0125cc5e8c63 100644
--- a/pkgs/by-name/li/listmonk/frontend.nix
+++ b/pkgs/by-name/li/listmonk/frontend.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-pOBW3E3Nw+4IEwnNxNjZ+QfR7IF9Zk6MxnD8pFzssro=";
+    hash = "sha256-FVnODCSLJYXb9KO2nNV52Z6hza+1619KjXNtXqmZv8o=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index cc7b83e15737..06c74debd822 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "listmonk";
-  version = "5.1.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "knadh";
     repo = "listmonk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rb0/T7I6yLGJBXikOHuXwDdW20nFXpssXfgViHSIIOU=";
+    hash = "sha256-qfFspzAbb+wCv0rVasfgEVUgbFuFLR1ouT3LeWyKShQ=";
   };
 
-  vendorHash = "sha256-bFUWjaaFHB2pnGHBsvUBS2icQkMrB/CfXFa+3vGFFvU=";
+  vendorHash = "sha256-R4chuOzpy/aEB5i5owZV3M7ByqnrXzxLaCeUOcjzQKE=";
 
   nativeBuildInputs = [
     stuffbin
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
       vfsMappings = [
         "config.toml.sample"
         "schema.sql"
-        "queries.sql"
+        "queries"
         "permissions.json"
         "static/public:/public"
         "${finalAttrs.passthru.frontend}/altcha.umd.js:/public/static/altcha.umd.js"
