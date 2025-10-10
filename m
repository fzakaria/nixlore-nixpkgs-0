From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] simplex-chat-desktop: 6.3.6 -> 6.3.7
Date: Fri, 10 Oct 2025 17:45:28 +0000
Message-ID: <450745.patch.b0d1ada2e8cc@nixpkgs.nixlore.dev>
In-Reply-To: <450745@nixpkgs.nixlore.dev>
References: <450745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450745/commits/b0d1ada2e8cc98d234909c8c6105c455d1ea5425
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/simplex-chat/simplex-chat/releases/tag/v6.3.7

Signed-off-by: misilelab <misileminecord@gmail.com>
(cherry picked from commit 43c979cf2af43c1df8a1fb2cfe614d3c7b2fa369)
---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 185e957f4231..921683926b16 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "simplex-chat-desktop";
-  version = "6.3.6";
+  version = "6.3.7";
 
   src = fetchurl {
     url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
-    hash = "sha256-EvDDWLgucqTPcf9eC2q9IJKfo1mxRAo82PAzkzxVESc=";
+    hash = "sha256-PsUSSs6HTV3gGbdH+hPifZ2Ak6j1vNSAHsqaL5U1lbY=";
   };
 
   appimageContents = appimageTools.extract {
