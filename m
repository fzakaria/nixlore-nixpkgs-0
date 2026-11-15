From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alloy: set meta.mainProgram
Date: Sun, 15 Nov 2026 16:28:53 +0000
Message-ID: <588655.patch.8d813785d83c@nixpkgs.nixlore.dev>
In-Reply-To: <588655@nixpkgs.nixlore.dev>
References: <588655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588655/commits/8d813785d83c633ddbeafd993b63e17bbb90a711
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 5d4ce53daecf..c3ae897abcab 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -64,6 +64,7 @@ let
         license = lib.licenses.mit;
         platforms = lib.platforms.unix;
         maintainers = with lib.maintainers; [ notbandali ];
+        mainProgram = pname;
       };
     };
 
