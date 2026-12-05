From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zaz: add iedame to maintainers
Date: Sat, 05 Dec 2026 07:47:38 +0000
Message-ID: <597835.patch.f2f346c241d5@nixpkgs.nixlore.dev>
In-Reply-To: <597835@nixpkgs.nixlore.dev>
References: <597835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597835/commits/f2f346c241d50ef9bca3da5951b592544e011edb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/za/zaz/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zaz/package.nix b/pkgs/by-name/za/zaz/package.nix
index 5c1dc9b9c493..9c4a848fce67 100644
--- a/pkgs/by-name/za/zaz/package.nix
+++ b/pkgs/by-name/za/zaz/package.nix
@@ -100,7 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Puzzle game about arranging balls in triplets, like Luxor, Zuma, or Puzzle Bobble";
     homepage = "https://zaz.sourceforge.net/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      iedame
+    ];
     platforms = lib.platforms.all;
     mainProgram = "zaz";
   };
