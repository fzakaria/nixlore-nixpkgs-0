From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] complete-alias: fix license
Date: Mon, 12 Oct 2026 18:28:20 +0000
Message-ID: <573306.patch.0b9dd01a7e69@nixpkgs.nixlore.dev>
In-Reply-To: <573306@nixpkgs.nixlore.dev>
References: <573306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573306/commits/0b9dd01a7e695242a63d4c2312a90985dc0121d4
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/co/complete-alias/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/complete-alias/package.nix b/pkgs/by-name/co/complete-alias/package.nix
index 6d29ebdf58da..da3a44299f9f 100644
--- a/pkgs/by-name/co/complete-alias/package.nix
+++ b/pkgs/by-name/co/complete-alias/package.nix
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Automagical shell alias completion";
     homepage = "https://github.com/cykerway/complete-alias";
-    license = lib.licenses.lgpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ tuxinaut ];
     mainProgram = "complete_alias";
   };
