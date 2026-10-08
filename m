From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-chinese-addons: fix license
Date: Thu, 08 Oct 2026 12:36:54 +0000
Message-ID: <571707.patch.0c61a2eef59b@nixpkgs.nixlore.dev>
In-Reply-To: <571707@nixpkgs.nixlore.dev>
References: <571707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571707/commits/0c61a2eef59b87872b2827e929f12da0d383af32
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../inputmethods/fcitx5/fcitx5-chinese-addons.nix      | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
index ad30c9c35f85..2ed79778ea0f 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
@@ -78,10 +78,12 @@ stdenv.mkDerivation rec {
     description = "Addons related to Chinese, including IME previous bundled inside fcitx4";
     mainProgram = "scel2org5";
     homepage = "https://github.com/fcitx/fcitx5-chinese-addons";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl21Plus
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        lgpl21Plus
+        unicode-dfs-2016
+      ];
     maintainers = with lib.maintainers; [ poscat ];
     platforms = lib.platforms.linux;
   };
