From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatzone-desktop: 5.7.0 -> 5.8.1
Date: Sun, 08 Nov 2026 21:17:43 +0000
Message-ID: <585117.patch.c24b3d8f2ad3@nixpkgs.nixlore.dev>
In-Reply-To: <585117@nixpkgs.nixlore.dev>
References: <585117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585117/commits/c24b3d8f2ad31ac24d29cb848ee42bffb21d322c
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatzone-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
index 0ceae7faead5..afd815363652 100644
--- a/pkgs/by-name/ch/chatzone-desktop/package.nix
+++ b/pkgs/by-name/ch/chatzone-desktop/package.nix
@@ -10,10 +10,10 @@
 
 let
   pname = "chatzone-desktop";
-  version = "5.7.0";
+  version = "5.8.1";
   src = fetchurl {
-    url = "https://ir.ozone.ru/s3/chatzone-clients/ci/5.7.0/1258/chatzone-desktop-linux-5.7.0.AppImage";
-    hash = "sha256-t8qAdrvs1M9NuaQYZj+pCaYiSb4TZc7rY1rJVjSYaAE=";
+    url = "https://ir.ozone.ru/s3/chatzone-clients/ci/5.8.0/1390/chatzone-desktop-linux-5.8.1.AppImage";
+    hash = "sha256-HLoHlR5vwHLCh5rFqfajPTWJwL6grzS3cgxT0Fjptoo=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
