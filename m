From: "MarkRijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] hwall: use nixfmt to reformat .nix package
Date: Fri, 07 Aug 2026 17:05:55 +0000
Message-ID: <550241.patch.7c35684b9de2@nixpkgs.nixlore.dev>
In-Reply-To: <550241@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241/commits/7c35684b9de2da06945dcb1add7844d82d7b5faa
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed unnecessary closing braces and adjusted formatting.
---
 pkgs/by-name/hw/hwall/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
index be6e3b73391f..9d1f9a1dba91 100644
--- a/pkgs/by-name/hw/hwall/package.nix
+++ b/pkgs/by-name/hw/hwall/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-zQ4bbPV+ApX0Uq+BLLbqaCki9VZF1c5i8u160QBAAsY=";
 
   __structuredAttrs = true;
- 
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook4 # sets XDG_DATA_DIRS, GDK_PIXBUF_MODULE_FILE, GIO_EXTRA_MODULES
@@ -73,5 +73,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "hwall";
     platforms = platforms.linux;
   };
-}
-)
+})
