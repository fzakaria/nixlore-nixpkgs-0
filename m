From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freecad: set `meta.mainProgram`
Date: Sun, 26 Jul 2026 09:55:46 +0000
Message-ID: <545893.patch.dfb33d7ba605@nixpkgs.nixlore.dev>
In-Reply-To: <545893@nixpkgs.nixlore.dev>
References: <545893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545893/commits/dfb33d7ba60526373aaefcfa473f38edb1452ebf
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 684954c41e8d..581a8740135c 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -211,6 +211,7 @@ freecad-utils.makeCustomizable (
         grimmauld
       ];
       platforms = lib.platforms.linux;
+      mainProgram = "freecad";
     };
   })
 )
