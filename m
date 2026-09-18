From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/52] jrl-cmakemodules: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:29 +0000
Message-ID: <564645.patch.86161497a600@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/86161497a60079ad39e61036a0d7dc1d88c4daeb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
index 70c72be8037b..8745a63f2c92 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
@@ -28,7 +28,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   meta = jrl-cmakemodules.meta // {
     description = "Release scripting tools for JRL CMake modules";
