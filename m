From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] amethyst-mod-manager: add maintainer keenanweaver
Date: Sat, 02 May 2026 12:15:20 +0000
Message-ID: <515858.patch.59b648c4e8ce@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/59b648c4e8cef4f816c01f9d4063888071ba7c97
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 06ca12878e7e..72ff537efa49 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -157,7 +157,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/ChrisDKN/Amethyst-Mod-Manager";
     changelog = "https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/${finalAttrs.src.tag}/Changelog.txt";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ RoGreat ];
+    maintainers = with lib.maintainers; [
+      RoGreat
+      keenanweaver
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "amethyst-mod-manager";
   };
