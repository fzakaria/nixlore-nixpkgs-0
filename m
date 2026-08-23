From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoho-mail-desktop: 1.9.2 -> 1.10.3
Date: Sun, 23 Aug 2026 13:43:24 +0000
Message-ID: <555746.patch.dadeaea5758c@nixpkgs.nixlore.dev>
In-Reply-To: <555746@nixpkgs.nixlore.dev>
References: <555746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555746/commits/dadeaea5758cb23427aee920d1f4840adac1ebd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
index abb7365ccce4..6acffb414988 100644
--- a/pkgs/by-name/zo/zoho-mail-desktop/package.nix
+++ b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "zoho-mail-desktop";
-  version = "1.9.2";
+  version = "1.10.3";
 
   src = fetchurl {
     url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${version}.AppImage";
-    hash = "sha256-bEvkDN6XST/ff4A0J1acPw6GawUpeHaty2+9f6tl+Ag=";
+    hash = "sha256-aUOEdjSkSgWx3wUZqYFJeZ+h0rToEGeP22iTYD8k6F4=";
   };
 
   appimageContents = appimageTools.extract {
