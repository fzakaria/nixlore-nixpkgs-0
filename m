From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] simplex-chat-desktop: 6.3.4 -> 6.3.5
Date: Fri, 10 Oct 2025 17:45:26 +0000
Message-ID: <450745.patch.e023abdbc759@nixpkgs.nixlore.dev>
In-Reply-To: <450745@nixpkgs.nixlore.dev>
References: <450745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450745/commits/e023abdbc75940bd35a88f8170435883feaf0d97
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/simplex-chat/simplex-chat/releases/tag/v6.3.5

Signed-off-by: misilelab <misileminecord@gmail.com>
(cherry picked from commit 521035633b94b7120f12fef8f571ab35d2d71eb0)
---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 51e32aecd6bb..b87a0087ef8a 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "simplex-chat-desktop";
-  version = "6.3.4";
+  version = "6.3.5";
 
   src = fetchurl {
     url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
-    hash = "sha256-BE0JOcl3UbYoqzihgoqfcM1yxvxodSGdm8QaBgVhHBY=";
+    hash = "sha256-eyiEEmGauzM8fYxsbPj5egcWdK0IAgzze7XNuS+38mw=";
   };
 
   appimageContents = appimageTools.extract {
