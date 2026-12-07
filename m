From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: 2.150.0 -> 2.153.0
Date: Mon, 07 Dec 2026 12:31:44 +0000
Message-ID: <598743.patch.63856413018d@nixpkgs.nixlore.dev>
In-Reply-To: <598743@nixpkgs.nixlore.dev>
References: <598743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598743/commits/63856413018dbbe4c1b0cbadd2634b742dbdb450
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendeley/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendeley/package.nix b/pkgs/by-name/me/mendeley/package.nix
index 60ff5d5f969d..7ea92a57a1ba 100644
--- a/pkgs/by-name/me/mendeley/package.nix
+++ b/pkgs/by-name/me/mendeley/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mendeley";
-  version = "2.150.0";
+  version = "2.153.0";
 
   src = fetchurl {
     url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-SSvL2GprttW3goYP6G47qmkZwJL5XF1Vv2kwh362wGg=";
+    hash = "sha256-Jpb7bNLDECha6aOHQtJuqTTlOidiiEaKntm/TXCUnhY=";
   };
 
   strictDeps = true;
