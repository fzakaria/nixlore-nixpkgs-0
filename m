From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plemoljp: remove yvnth as maintainer
Date: Mon, 16 Nov 2026 15:25:32 +0000
Message-ID: <589062.patch.bcff2140ff86@nixpkgs.nixlore.dev>
In-Reply-To: <589062@nixpkgs.nixlore.dev>
References: <589062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589062/commits/bcff2140ff8694dbcc9cff6bec8f76f97cae55f6
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plemoljp/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pl/plemoljp/package.nix b/pkgs/by-name/pl/plemoljp/package.nix
index 82477af37ad7..e180d6ff6608 100644
--- a/pkgs/by-name/pl/plemoljp/package.nix
+++ b/pkgs/by-name/pl/plemoljp/package.nix
@@ -38,9 +38,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/yuru7/PlemolJP";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      kachick
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ kachick ];
   };
 })
