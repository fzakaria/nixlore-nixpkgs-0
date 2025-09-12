From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.15 -> 1.14.16
Date: Fri, 12 Sep 2025 12:20:09 +0000
Message-ID: <442358.patch.c48fce83432c@nixpkgs.nixlore.dev>
In-Reply-To: <442358@nixpkgs.nixlore.dev>
References: <442358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442358/commits/c48fce83432c6b702139afd42f35019d9d9b4f9c
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

- 1.14.16  (12/09/2025)
  - Bug fixes & stability improvements
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index e9f646dd4c3d..8569087b9db8 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,13 +39,13 @@
 
 let
   pname = "pcloud";
-  version = "1.14.15";
-  code = "XZnIXD5ZeetbMDef3yJKjqE1C5hem0svBpPy";
+  version = "1.14.16";
+  code = "XZbJvD5ZfXtwygX5xg7F9ywtRup5H5sBvfhy";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-/9JPGA4He1XXy5OhZvfWok3mjnbPZadXK2M8Irf363k=";
+    hash = "sha256-6K7QPr3MtZvRZt84N8+i8QZBaKHHeTY1bXMdO+wUCr0=";
   };
 
   appimageContents = appimageTools.extractType2 {
