From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-language-server: fix license
Date: Fri, 02 Oct 2026 17:07:54 +0000
Message-ID: <569513.patch.31fed7121195@nixpkgs.nixlore.dev>
In-Reply-To: <569513@nixpkgs.nixlore.dev>
References: <569513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569513/commits/31fed7121195a7a554f00e71d5c77e9e21b39fc4
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ar/arduino-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arduino-language-server/package.nix b/pkgs/by-name/ar/arduino-language-server/package.nix
index 9ea573df9e17..041b4ff1a4bf 100644
--- a/pkgs/by-name/ar/arduino-language-server/package.nix
+++ b/pkgs/by-name/ar/arduino-language-server/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "arduino-language-server";
     homepage = "https://github.com/arduino/arduino-language-server";
     changelog = "https://github.com/arduino/arduino-language-server/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.asl20;
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ BattleCh1cken ];
   };
 })
