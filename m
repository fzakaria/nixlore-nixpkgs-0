From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/52] graphlan: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:25 +0000
Message-ID: <564645.patch.c2ab2aa8043f@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/c2ab2aa8043ff787d661f49631ee4be1084240a1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphlan/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphlan/package.nix b/pkgs/by-name/gr/graphlan/package.nix
index 3d4dcd726ef2..e49f5eb6f7f6 100644
--- a/pkgs/by-name/gr/graphlan/package.nix
+++ b/pkgs/by-name/gr/graphlan/package.nix
@@ -22,7 +22,6 @@ python3Packages.buildPythonApplication {
   '';
 
   __structuredAttrs = true;
-  strictDeps = true;
   build-system = with python3Packages; [ setuptools ];
   dependencies = with python3Packages; [
     biopython
