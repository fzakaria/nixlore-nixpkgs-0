From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/59] amethyst-mod-manager: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:09 +0000
Message-ID: <584769.patch.49f6182255d2@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/49f6182255d295f72f902dcd65d560fbee5900c1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 2675fc24d2ce..38f6744eef05 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -38,8 +38,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-uF7B/lJIy96d9yKMLP/80FR5LgyX34MnxarMlSvx2Y0=";
   };
 
-  __structuredAttrs = true;
-
   patches = [
     ./disable-update-notifications.diff
   ];
