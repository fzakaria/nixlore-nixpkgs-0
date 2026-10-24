From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.gsconnect: 72 -> 74
Date: Sat, 24 Oct 2026 11:47:56 +0000
Message-ID: <578296.patch.37687169e3b8@nixpkgs.nixlore.dev>
In-Reply-To: <578296@nixpkgs.nixlore.dev>
References: <578296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578296/commits/37687169e3b8db51a46d7b236bc1b01d65f07bb7
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GSConnect/gnome-shell-extension-gsconnect/releases/tag/v73
https://github.com/GSConnect/gnome-shell-extension-gsconnect/releases/tag/v74
---
 pkgs/desktops/gnome/extensions/gsconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
index f08899d044db..6d9dc0cb694c 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/default.nix
+++ b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-gsconnect";
-  version = "72";
+  version = "74";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GSConnect";
     repo = "gnome-shell-extension-gsconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w9MQVEUQUcO1lqftBi76w5xSTlryKuZJxE6Ogg1J+ho=";
+    hash = "sha256-aTU7wbS+u2NiBo+NSMg7Bbf8BY7GTnZDZaqqN/XxCdA=";
   };
 
   patches = [
