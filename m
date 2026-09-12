From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luit: 20250912 -> 20260907
Date: Sat, 12 Sep 2026 13:50:36 +0000
Message-ID: <562599.patch.821123f01f92@nixpkgs.nixlore.dev>
In-Reply-To: <562599@nixpkgs.nixlore.dev>
References: <562599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562599/commits/821123f01f92e99a777102cc6d225006f60461a5
X-GitHub-Login: r-ryantm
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
