From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nakama: 3.40.0 -> 3.41.0
Date: Tue, 20 Oct 2026 18:07:02 +0000
Message-ID: <576495.patch.3230a873f225@nixpkgs.nixlore.dev>
In-Reply-To: <576495@nixpkgs.nixlore.dev>
References: <576495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576495/commits/3230a873f22520653915c7174e1c1dfa7cb20fe8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/heroiclabs/nakama/releases/tag/v3.41.0

nakama 3.41.0 requires Go >= 1.27.1, so build with buildGo127Module.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/na/nakama/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
index e40d4f3e597a..08429798a9bd 100644
--- a/pkgs/by-name/na/nakama/package.nix
+++ b/pkgs/by-name/na/nakama/package.nix
@@ -1,18 +1,18 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "nakama";
-  version = "3.40.0";
+  version = "3.41.0";
 
   src = fetchFromGitHub {
     owner = "heroiclabs";
     repo = "nakama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQX3xxBNO+lluaq2PZnOCovM8O8bFpXEoi5e2H70wwM=";
+    hash = "sha256-2ogc3Qqk8Eorz9ETvLqQa18QubvtwZ07fDJpZWVMPBA=";
   };
 
   vendorHash = null;
