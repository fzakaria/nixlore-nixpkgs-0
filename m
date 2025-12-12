From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elegant-sddm: add redlonghead to maintainers
Date: Fri, 12 Dec 2025 04:43:58 +0000
Message-ID: <470060.patch.6bbcc6003c56@nixpkgs.nixlore.dev>
In-Reply-To: <470060@nixpkgs.nixlore.dev>
References: <470060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470060/commits/6bbcc6003c5666f664c2cf68070331a3acfc4fdf
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elegant-sddm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elegant-sddm/package.nix b/pkgs/by-name/el/elegant-sddm/package.nix
index 2a5956b71023..aba9e5b902c2 100644
--- a/pkgs/by-name/el/elegant-sddm/package.nix
+++ b/pkgs/by-name/el/elegant-sddm/package.nix
@@ -47,6 +47,9 @@ stdenvNoCC.mkDerivation {
     description = "Sleek and stylish SDDM theme crafted in QML for Qt6";
     homepage = "https://github.com/rainD4X/Elegant-sddm-qt6";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      redlonghead
+    ];
   };
 }
