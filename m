From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud31Packages.apps.memories: drop
Date: Mon, 06 Apr 2026 17:31:24 +0000
Message-ID: <507327.patch.5b7a8fdc5bd1@nixpkgs.nixlore.dev>
In-Reply-To: <507327@nixpkgs.nixlore.dev>
References: <507327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507327/commits/5b7a8fdc5bd1ca46e7a8a29b5f2751b3b57e722b
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nextcloud v32 was droped in nixpkgs already
---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 9f2a35716f1d..e49f1e45ccf4 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -12,12 +12,11 @@
 }:
 let
   latestVersionForNc = {
-    "31" = {
+    "32" = {
       version = "7.8.2";
       appHash = "sha256-O59G5kUkYlYxr8p/vEqs3LqLRKJZbeEgDhdY5eHfnZg=";
       srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
     };
-    "32" = latestVersionForNc."31";
     "33" = {
       version = "8.0.1";
       appHash = "sha256-B+O78qjBQbmMnFAvH/5a+YBive+rkBG9AKTX7G3qNR0=";
