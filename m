From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/84] catppuccin-qt5ct: add nullcube as maintainer
Date: Mon, 11 Aug 2025 07:13:48 +0000
Message-ID: <432727.patch.6291750b82a2@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/6291750b82a2b58fced341a161685195cae81e98
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-qt5ct/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catppuccin-qt5ct/package.nix b/pkgs/by-name/ca/catppuccin-qt5ct/package.nix
index d0b4c5380931..5705518c2fc1 100644
--- a/pkgs/by-name/ca/catppuccin-qt5ct/package.nix
+++ b/pkgs/by-name/ca/catppuccin-qt5ct/package.nix
@@ -25,7 +25,10 @@ stdenvNoCC.mkDerivation {
     description = "Soothing pastel theme for qt5ct";
     homepage = "https://github.com/catppuccin/qt5ct";
     license = licenses.mit;
-    maintainers = with maintainers; [ pluiedev ];
+    maintainers = with maintainers; [
+      pluiedev
+      nullcube
+    ];
     platforms = platforms.all;
   };
 }
