From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sydbox: 3.59.0 -> 3.60.0
Date: Tue, 24 Nov 2026 15:00:52 +0000
Message-ID: <592611.patch.fe0c32152c76@nixpkgs.nixlore.dev>
In-Reply-To: <592611@nixpkgs.nixlore.dev>
References: <592611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592611/commits/fe0c32152c7663c6cae42b6b587d7861eb1cbea7
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.exherbo.org/Sydbox/sydbox/-/compare/v3.59.0...v3.60.0

Changelog: https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v3.60.0/ChangeLog.md
---
 pkgs/by-name/sy/sydbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index e9e8453c2743..ca077b22b6f4 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sydbox";
-  version = "3.59.0";
+  version = "3.60.0";
 
   outputs = [
     "out"
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Sydbox";
     repo = "sydbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2hpLvclVjl42TKN3rt5w9MgoQigOpluNQaYSjbVyujY=";
+    hash = "sha256-T3DBDBNAE+4RS8YwxG7bSZXXPNu+fr2V1E9H84T0rUs=";
   };
 
-  cargoHash = "sha256-T0LiEiKIMVylTn6gDtd5zHVz9DLzqBBZ+wTo9bwLlt8=";
+  cargoHash = "sha256-hrNhWlBDUPV52ge4sRKSsqS06CpVL36mMkvYS7iOTpM=";
 
   nativeBuildInputs = [
     mandoc
