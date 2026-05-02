From: "korih" <mail@korih.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-mac: 2.26.10.18 -> 2.26.17.19
Date: Sat, 02 May 2026 00:32:35 +0000
Message-ID: <515683.patch.23fb8081e364@nixpkgs.nixlore.dev>
In-Reply-To: <515683@nixpkgs.nixlore.dev>
References: <515683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515683/commits/23fb8081e36467049f72e1a86f5e7aedf6364830
X-GitHub-Login: korih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index d9cef26bc0db..81f8b6a61648 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.26.10.18";
+  version = "2.26.17.19";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master";
-    hash = "sha256-cQB2AF/emNHtSpf1DrjCV+yds8kbD2Lv9UTkAo7CZlM=";
+    hash = "sha256-/y3JYgNRAK6amRhjCrO1aJi4TzSyW5gHtosf/Qt1+gM=";
   };
 
   dontConfigure = true;
