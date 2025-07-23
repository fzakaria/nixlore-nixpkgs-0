From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tbox: add windows to meta.platforms
Date: Wed, 23 Jul 2025 20:55:13 +0000
Message-ID: <427863.patch.41324c7ba9cc@nixpkgs.nixlore.dev>
In-Reply-To: <427863@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863/commits/41324c7ba9cca0abd2851f2be8c4a1beb5f0bd38
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tb/tbox/package.nix b/pkgs/by-name/tb/tbox/package.nix
index 16f26e2d82d4..ba96fe2f7a9a 100644
--- a/pkgs/by-name/tb/tbox/package.nix
+++ b/pkgs/by-name/tb/tbox/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     description = "Glib-like multi-platform c library";
     homepage = "https://docs.tboox.org";
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ windows;
     maintainers = with maintainers; [ wineee ];
   };
 }
