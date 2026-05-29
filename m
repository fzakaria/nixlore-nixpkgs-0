From: "MonsieurMachine" <ulysse.cura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix startupWMClass value
Date: Fri, 29 May 2026 21:41:49 +0000
Message-ID: <525722.patch.ccbe725a2741@nixpkgs.nixlore.dev>
In-Reply-To: <525722@nixpkgs.nixlore.dev>
References: <525722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525722/commits/ccbe725a2741a43a2543308442d1583820534d61
X-GitHub-Login: Monsieur-Machine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed startupWMClass from "Element" to "element"
---
 pkgs/by-name/el/element-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index c4e70b9ab233..e005632a6c81 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
         "InstantMessaging"
         "Chat"
       ];
-      startupWMClass = "Element";
+      startupWMClass = "element";
       mimeTypes = [
         "x-scheme-handler/element"
         "x-scheme-handler/io.element.desktop"
