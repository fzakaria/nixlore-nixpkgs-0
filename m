From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-plymouth: 0-unstable-2026-02-18 -> 0-unstable-2026-04-28
Date: Thu, 30 Apr 2026 09:31:56 +0000
Message-ID: <515021.patch.c171a1f3ac34@nixpkgs.nixlore.dev>
In-Reply-To: <515021@nixpkgs.nixlore.dev>
References: <515021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515021/commits/c171a1f3ac34f658f7bb369b64911578e4bebeef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-plymouth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
index e5bbddad6fe5..d3890431bbdf 100644
--- a/pkgs/by-name/ca/catppuccin-plymouth/package.nix
+++ b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
@@ -19,13 +19,13 @@ assert lib.assertOneOf "${pname}: color variant" variant validVariants;
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "0-unstable-2026-02-18";
+  version = "0-unstable-2026-04-28";
 
   src = fetchFromGitHub {
     owner = "catppuccin";
     repo = "plymouth";
-    rev = "da38011d25f6f36152f2409372dfadb11c8f047c";
-    hash = "sha256-3JK4lX2ZmxysITDEEkhBLkyINUeCzvu5nUgrpvWZ+ZE=";
+    rev = "198eba2071d80e4a23b8f51a5859e8f4acf8de6c";
+    hash = "sha256-2hGe8VOj1EhpwX51q8AcTfuVBByEHskBj89FX5YZqXc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/themes/catppuccin-${variant}";
