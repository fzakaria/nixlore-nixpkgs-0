From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/52] ubports-click: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:51 +0000
Message-ID: <564645.patch.4fa1ab6df5d9@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/4fa1ab6df5d9afaafc598bf68731e234f3c24756
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-click/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-click/package.nix b/pkgs/by-name/ub/ubports-click/package.nix
index 8bbf7b66e49d..8ac74e640764 100644
--- a/pkgs/by-name/ub/ubports-click/package.nix
+++ b/pkgs/by-name/ub/ubports-click/package.nix
@@ -66,8 +66,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       patchShebangs bin/click
     '';
 
-  strictDeps = true;
-
   pkgsBuildBuild = [
     pkg-config
   ];
