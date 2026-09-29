From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butterfly: fix license
Date: Tue, 29 Sep 2026 13:34:15 +0000
Message-ID: <568260.patch.a7dc7a83e6cb@nixpkgs.nixlore.dev>
In-Reply-To: <568260@nixpkgs.nixlore.dev>
References: <568260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568260/commits/a7dc7a83e6cbe2f2c1ebb1d03caae5c579c86a94
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/bu/butterfly/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 466de674e3d6..4ad3e4a05c1d 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -76,11 +76,13 @@ flutter344.buildFlutterApplication {
     description = "Note taking app where your ideas come first";
     homepage = "https://github.com/LinwoodDev/Butterfly";
     mainProgram = "butterfly";
-    license = with lib.licenses; [
-      agpl3Plus
-      cc-by-sa-40
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        agpl3Only
+        cc-by-sa-40
+        asl20
+      ];
     maintainers = [ ];
     platforms = [
       "aarch64-linux"
