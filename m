From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suwidgets: fix license
Date: Wed, 07 Oct 2026 16:45:46 +0000
Message-ID: <571415.patch.3258ea24c139@nixpkgs.nixlore.dev>
In-Reply-To: <571415@nixpkgs.nixlore.dev>
References: <571415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571415/commits/3258ea24c13902cb6d40b30e2e6172d5d674465f
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/su/suwidgets/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/suwidgets/package.nix b/pkgs/by-name/su/suwidgets/package.nix
index 9bf543090671..8e6846b80e15 100644
--- a/pkgs/by-name/su/suwidgets/package.nix
+++ b/pkgs/by-name/su/suwidgets/package.nix
@@ -44,7 +44,13 @@ stdenv.mkDerivation {
   meta = {
     description = "Sigutils-related widgets";
     homepage = "https://github.com/BatchDrake/SuWidgets";
-    license = lib.licenses.gpl3;
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        gpl3Plus
+        asl20
+      ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       polygon
