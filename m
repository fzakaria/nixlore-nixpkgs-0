From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] apio: fix license
Date: Fri, 13 Nov 2026 11:32:27 +0000
Message-ID: <587622.patch.0cbec959a3cb@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/0cbec959a3cb47719354cab07dd88fd59a1e0317
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/ap/apio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apio/package.nix b/pkgs/by-name/ap/apio/package.nix
index 0d9fb3e65210..913808628df6 100644
--- a/pkgs/by-name/ap/apio/package.nix
+++ b/pkgs/by-name/ap/apio/package.nix
@@ -79,7 +79,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Open source ecosystem for open FPGA boards";
     mainProgram = "apio";
     homepage = "https://github.com/FPGAwars/apio";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ Luflosi ];
   };
 })
