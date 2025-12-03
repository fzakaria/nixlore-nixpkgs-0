From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elf-dissector: remove `with lib;` in meta
Date: Wed, 03 Dec 2025 20:44:28 +0000
Message-ID: <467594.patch.0840556358a3@nixpkgs.nixlore.dev>
In-Reply-To: <467594@nixpkgs.nixlore.dev>
References: <467594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467594/commits/0840556358a3bcd540b188fbf76b8f222f1524fa
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elf-dissector/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/elf-dissector/package.nix b/pkgs/by-name/el/elf-dissector/package.nix
index 47344f04e180..6b01758f715d 100644
--- a/pkgs/by-name/el/elf-dissector/package.nix
+++ b/pkgs/by-name/el/elf-dissector/package.nix
@@ -43,8 +43,6 @@ stdenv.mkDerivation {
     homepage = "https://invent.kde.org/sdk/elf-dissector";
     description = "Tools for inspecting, analyzing and optimizing ELF files";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
-      philiptaron
-    ];
+    maintainers = [ lib.maintainers.philiptaron ];
   };
 }
