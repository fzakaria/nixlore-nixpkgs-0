From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] formatter: fix license
Date: Fri, 13 Nov 2026 11:32:26 +0000
Message-ID: <587622.patch.7e4a793916e5@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/7e4a793916e54332780ad2183b6421c8dbaaf9a7
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/fo/formatter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/formatter/package.nix b/pkgs/by-name/fo/formatter/package.nix
index 76b3a38bb64f..9682b4504daa 100644
--- a/pkgs/by-name/fo/formatter/package.nix
+++ b/pkgs/by-name/fo/formatter/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ xiorcale ];
     teams = [ lib.teams.pantheon ];
     platforms = lib.platforms.linux;
-    license = lib.licenses.lgpl2Plus;
+    license = lib.licenses.lgpl21Plus;
     mainProgram = "com.github.djaler.formatter";
   };
 })
