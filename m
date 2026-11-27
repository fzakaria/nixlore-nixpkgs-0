From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantum-espresso: add riscv64-linux support
Date: Fri, 27 Nov 2026 15:10:22 +0000
Message-ID: <594219.patch.4bd756311013@nixpkgs.nixlore.dev>
In-Reply-To: <594219@nixpkgs.nixlore.dev>
References: <594219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594219/commits/4bd756311013fe8d4229c4d44cf7e60f9b3931fc
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quantum-espresso/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quantum-espresso/package.nix b/pkgs/by-name/qu/quantum-espresso/package.nix
index 29274771c505..24ae16f5e66c 100644
--- a/pkgs/by-name/qu/quantum-espresso/package.nix
+++ b/pkgs/by-name/qu/quantum-espresso/package.nix
@@ -136,9 +136,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.quantum-espresso.org/";
     license = lib.licenses.gpl2;
-    platforms = [
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.costrouc ];
   };
 }
