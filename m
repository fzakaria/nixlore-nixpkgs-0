From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] binaryninja-free: add timschumi to maintainers
Date: Sun, 07 Dec 2025 21:54:35 +0000
Message-ID: <468801.patch.7cd9b0d5b40f@nixpkgs.nixlore.dev>
In-Reply-To: <468801@nixpkgs.nixlore.dev>
References: <468801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468801/commits/7cd9b0d5b40fc350646ffd61656869a7cf2ea017
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binaryninja-free/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index 8587b78bc42c..0675fb730d59 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -92,7 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
       free = false;
     };
     mainProgram = "binaryninja";
-    maintainers = with lib.maintainers; [ scoder12 ];
+    maintainers = with lib.maintainers; [
+      scoder12
+      timschumi
+    ];
     platforms = [ "x86_64-linux" ];
   };
 })
