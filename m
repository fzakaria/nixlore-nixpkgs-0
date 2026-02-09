From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ultralytics: add mana-byte to maintainers
Date: Mon, 09 Feb 2026 10:24:34 +0000
Message-ID: <488684.patch.0cb72793413b@nixpkgs.nixlore.dev>
In-Reply-To: <488684@nixpkgs.nixlore.dev>
References: <488684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488684/commits/0cb72793413b8d468fb43c8efb27f5d65015b869
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 1483ee21092a..97758e5cd935 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -134,6 +134,9 @@ buildPythonPackage (finalAttrs: {
     description = "Train YOLO models for computer vision tasks";
     mainProgram = "yolo";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ osbm ];
+    maintainers = with lib.maintainers; [
+      osbm
+      mana-byte
+    ];
   };
 })
