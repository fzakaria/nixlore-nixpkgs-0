From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] iftop: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:31 +0000
Message-ID: <578179.patch.c73f9bc59533@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/c73f9bc59533c45cb7ebaf367f20872b92dd7f19
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/iftop.nix  | 2 ++
 pkgs/by-name/if/iftop/package.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/iftop.nix b/nixos/modules/programs/iftop.nix
index dee64502e7f7..9c405dd8891b 100644
--- a/nixos/modules/programs/iftop.nix
+++ b/nixos/modules/programs/iftop.nix
@@ -9,6 +9,8 @@ let
   cfg = config.programs.iftop;
 in
 {
+  meta.maintainers = [ lib.maintainers.booxter ];
+
   options = {
     programs.iftop.enable = lib.mkEnableOption "iftop and setcap wrapper for it";
   };
diff --git a/pkgs/by-name/if/iftop/package.nix b/pkgs/by-name/if/iftop/package.nix
index a867121f8979..5b10e5cecd41 100644
--- a/pkgs/by-name/if/iftop/package.nix
+++ b/pkgs/by-name/if/iftop/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     homepage = "http://ex-parrot.com/pdw/iftop/";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     mainProgram = "iftop";
   };
 })
