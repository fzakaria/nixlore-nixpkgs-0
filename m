From: "asmallpond" <clairemmorrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Tue, 02 Sep 2025 16:59:56 +0000
Message-ID: <439640.patch.ce89c12b624a@nixpkgs.nixlore.dev>
In-Reply-To: <439640@nixpkgs.nixlore.dev>
References: <439640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439640/commits/ce89c12b624a5dc6bfaae6d36f79deb890c2caa0
X-GitHub-Login: asmallpond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the todoist version to download the latest version of the software.
---
 pkgs/by-name/to/todoist-electron/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/todoist-electron/package.nix b/pkgs/by-name/to/todoist-electron/package.nix
index 5c00493166f8..357e3c398243 100644
--- a/pkgs/by-name/to/todoist-electron/package.nix
+++ b/pkgs/by-name/to/todoist-electron/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "todoist-electron";
-  version = "9.8.0";
+  version = "9.19.0";
 
   src = fetchurl {
     url = "https://electron-dl.todoist.com/linux/Todoist-linux-${version}-x86_64-latest.AppImage";
