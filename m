From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystray: fix license
Date: Fri, 09 Oct 2026 17:11:03 +0000
Message-ID: <572188.patch.26e8f4e85ab3@nixpkgs.nixlore.dev>
In-Reply-To: <572188@nixpkgs.nixlore.dev>
References: <572188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572188/commits/26e8f4e85ab3d5165199a8522bb9acaf9a1f098d
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/pystray/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
index 107d5508098c..b7e72d47950d 100644
--- a/pkgs/development/python-modules/pystray/default.nix
+++ b/pkgs/development/python-modules/pystray/default.nix
@@ -73,10 +73,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/moses-palmer/pystray";
     description = "This library allows you to create a system tray icon";
-    license = with lib.licenses; [
-      gpl3Plus
-      lgpl3Plus
-    ];
+    license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ jojosch ];
   };
