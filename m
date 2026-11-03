From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud32Packages.apps.memories: Drop nextcloud32 version
Date: Tue, 03 Nov 2026 09:03:04 +0000
Message-ID: <582597.patch.b23038ba6332@nixpkgs.nixlore.dev>
In-Reply-To: <582597@nixpkgs.nixlore.dev>
References: <582597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582597/commits/b23038ba63324c0aa840cc577856c10686515d3e
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nextcloud32 is dropped so this dropped the memories version for nc32
---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 671462f80cf6..2c38ed499039 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -12,11 +12,6 @@
 }:
 let
   latestVersionForNc = {
-    "32" = {
-      version = "7.8.2";
-      appHash = "sha256-O59G5kUkYlYxr8p/vEqs3LqLRKJZbeEgDhdY5eHfnZg=";
-      srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
-    };
     "33" = {
       version = "8.1.0";
       appHash = "sha256-SQ1gPdfICFqNBJM0dJOfKIJ/E1tBBcBQOjRdb/mKb04=";
