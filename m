From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keepkey: fix license
Date: Fri, 09 Oct 2026 16:35:10 +0000
Message-ID: <572176.patch.fb5bc659eb54@nixpkgs.nixlore.dev>
In-Reply-To: <572176@nixpkgs.nixlore.dev>
References: <572176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572176/commits/fb5bc659eb542855f4de61e90df0f562288027e5
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/keepkey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keepkey/default.nix b/pkgs/development/python-modules/keepkey/default.nix
index 9b63a34aa008..4b1016173cdd 100644
--- a/pkgs/development/python-modules/keepkey/default.nix
+++ b/pkgs/development/python-modules/keepkey/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     description = "KeepKey Python client";
     mainProgram = "keepkeyctl";
     homepage = "https://github.com/keepkey/python-keepkey";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ np ];
   };
 }
