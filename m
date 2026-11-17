From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zutty: 0.16-unstable-2024-08-18 -> 0.18-unstable-2026-11-16
Date: Tue, 17 Nov 2026 08:42:52 +0000
Message-ID: <589400.patch.022504a00861@nixpkgs.nixlore.dev>
In-Reply-To: <589400@nixpkgs.nixlore.dev>
References: <589400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589400/commits/022504a00861bf2984b5fd2f2109e83b79ef57fd
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zutty/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
index 5a6f7ebfb87d..3c93dde1f501 100644
--- a/pkgs/by-name/zu/zutty/package.nix
+++ b/pkgs/by-name/zu/zutty/package.nix
@@ -13,12 +13,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zutty";
-  version = "0.16-unstable-2024-08-18";
+  version = "0.18-unstable-2026-11-16";
 
   src = fetchgit {
     url = "https://git.hq.sig7.se/zutty.git";
-    rev = "04b2ca3b3aaa070c41583247f8112c31b6003886"; # 20240818
-    hash = "sha256-izUbn2B3RqIIOW9tuL7DFLqJdektCftxnpQssJMYxC8=";
+    rev = "e19e0264eb6adf5f6205d324917d5a1a057c84a9";
+    hash = "sha256-3o3kXhGBwFDhi7VJdFgNGUCjDfdlPVvM2WyRMu/Jv40=";
   };
 
   postPatch =
@@ -57,6 +57,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.rolfschr ];
     platforms = lib.platforms.linux;
-    broken = true; # Added 2026-09-19, fails with latest glibc
   };
 })
