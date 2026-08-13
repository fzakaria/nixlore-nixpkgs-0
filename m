From: "VisorCraft" <29009015+visorcraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongrel: 5.71.41 -> 5.71.42
Date: Thu, 13 Aug 2026 19:49:13 +0000
Message-ID: <552397.patch.caff734b5785@nixpkgs.nixlore.dev>
In-Reply-To: <552397@nixpkgs.nixlore.dev>
References: <552397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552397/commits/caff734b578544c35699ef6de2ad3f7c47839328
X-GitHub-Login: visorcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongrel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongrel/package.nix b/pkgs/by-name/mo/mongrel/package.nix
index 5418457122af..6f0a6c525798 100644
--- a/pkgs/by-name/mo/mongrel/package.nix
+++ b/pkgs/by-name/mo/mongrel/package.nix
@@ -9,11 +9,11 @@
 
 let
   pname = "mongrel";
-  version = "5.71.41";
+  version = "5.71.42";
 
   src = fetchurl {
     url = "https://downloads.visorcraft.com/mongrel/${version}/Mongrel_${version}_amd64.AppImage";
-    hash = "sha256-brOsELYwzD01yJ2rQnTsmPtvuIY6sGhB8AldCUGrigY=";
+    hash = "sha256-fC+GkeBogxwSm+AkFsqCVp3WRxr4T3gfNzkoOeaxvXE=";
   };
 
   appimageContents = appimageTools.extract {
