From: "banh" <chris@chrisbanh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runelite: add startupWMClass to .desktop
Date: Sat, 13 Dec 2025 08:27:14 +0000
Message-ID: <470380.patch.ae58ad4a488b@nixpkgs.nixlore.dev>
In-Reply-To: <470380@nixpkgs.nixlore.dev>
References: <470380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470380/commits/ae58ad4a488b7ce11868d6975426c78430b7d5ea
X-GitHub-Login: banhathome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runelite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/runelite/package.nix b/pkgs/by-name/ru/runelite/package.nix
index 158cc94fb9ce..883d5945183a 100644
--- a/pkgs/by-name/ru/runelite/package.nix
+++ b/pkgs/by-name/ru/runelite/package.nix
@@ -34,6 +34,7 @@ maven.buildMavenPackage rec {
     desktopName = "RuneLite";
     genericName = "Oldschool Runescape";
     categories = [ "Game" ];
+    startupWMClass = "net-runelite-client-RuneLite";
   };
 
   # tests require internet :(
