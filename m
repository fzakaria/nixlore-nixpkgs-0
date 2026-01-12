From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obsidian: 1.11.4 -> 1.11.5
Date: Mon, 12 Jan 2026 16:15:12 +0000
Message-ID: <479409.patch.c7a85b42c6a2@nixpkgs.nixlore.dev>
In-Reply-To: <479409@nixpkgs.nixlore.dev>
References: <479409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479409/commits/c7a85b42c6a299b5f0139b5a299f1984e357bbbf
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://obsidian.md/changelog/2026-01-20-desktop-v1.11.5/
---
 pkgs/by-name/ob/obsidian/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 8acb77d4b3fd..a55f6ca8e712 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -12,7 +12,7 @@
 }:
 let
   pname = "obsidian";
-  version = "1.11.4";
+  version = "1.11.5";
   appname = "Obsidian";
   meta = {
     description = "Powerful knowledge base that works on top of a local folder of plain text Markdown files";
@@ -43,9 +43,9 @@ let
     url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
     hash =
       if stdenv.hostPlatform.isDarwin then
-        "sha256-0CXSEKMlG1ZVgm1ivuJ2yzhw+UCQikyw82o0bJTWKjA="
+        "sha256-5orx4Fbf7t87dPC4lHO205tnLZ5zhtpxKGOIAva9K/Q="
       else
-        "sha256-wb5/e6hDGDad4x/La7cDOsdNTmzjogUnw387h2JcCLM=";
+        "sha256-j1hMEey5Z0gHkOZTGWdDQL/NKjT7S3qVu3Cpb88Zq68=";
   };
 
   icon = fetchurl {
