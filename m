From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luit: 20250912 -> 20260907
Date: Sun, 13 Sep 2026 19:50:27 +0000
Message-ID: <562995.patch.b66f2ebf229d@nixpkgs.nixlore.dev>
In-Reply-To: <562995@nixpkgs.nixlore.dev>
References: <562995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562995/commits/b66f2ebf229d645cc054c7bdb60268177fe9547d
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luit/package.nix b/pkgs/by-name/lu/luit/package.nix
index 86cc09527242..8afb64004195 100644
--- a/pkgs/by-name/lu/luit/package.nix
+++ b/pkgs/by-name/lu/luit/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "luit";
-  version = "20250912";
+  version = "20260907";
 
   src = fetchurl {
     url = "https://invisible-mirror.net/archives/luit/luit-${finalAttrs.version}.tgz";
-    hash = "sha256-RpWAYOZvNby4pRuiLaHBPXJtKKhsHPUgURvPeRS+854=";
+    hash = "sha256-l70T2j46pZeF1kUE03OJYSoyeVO7dYFQjF/qUYL59WE=";
   };
   hardeningDisable = [
     "bindnow"
