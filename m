From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix wmclass
Date: Sun, 14 Jun 2026 00:12:00 +0000
Message-ID: <531501.patch.3e1533f2b409@nixpkgs.nixlore.dev>
In-Reply-To: <531501@nixpkgs.nixlore.dev>
References: <531501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531501/commits/3e1533f2b409cfede4d4be8eba1fbb91ca861c06
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 118a37a0023c..b587a83dac02 100644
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
