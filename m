From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubioath-flutter: add ryand56 as maintainer
Date: Wed, 04 Mar 2026 10:16:58 +0000
Message-ID: <496531.patch.45e821edd6f3@nixpkgs.nixlore.dev>
In-Reply-To: <496531@nixpkgs.nixlore.dev>
References: <496531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496531/commits/45e821edd6f373eb1270f0431c5f89b350df4a9e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubioath-flutter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index b7adb2b7f475..7bfe461d5048 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -104,7 +104,10 @@ flutter341.buildFlutterApplication rec {
     mainProgram = "yubioath-flutter";
     homepage = "https://github.com/Yubico/yubioath-flutter";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lukegb ];
+    maintainers = with lib.maintainers; [
+      lukegb
+      ryand56
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
