From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] esdm: remove orichter from maintainers
Date: Mon, 13 Oct 2025 19:18:12 +0000
Message-ID: <451758.patch.dd70cc61170c@nixpkgs.nixlore.dev>
In-Reply-To: <451758@nixpkgs.nixlore.dev>
References: <451758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451758/commits/dd70cc61170c641e771bf42496167c05250a039a
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/es/esdm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/es/esdm/package.nix b/pkgs/by-name/es/esdm/package.nix
index 22995e7a076d..7226f1e05ff4 100644
--- a/pkgs/by-name/es/esdm/package.nix
+++ b/pkgs/by-name/es/esdm/package.nix
@@ -135,7 +135,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      orichter
       thillux
     ];
   };
