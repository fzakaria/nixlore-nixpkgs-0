From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] jrl-cmakemodules-scripts: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:29 +0000
Message-ID: <571869.patch.598209e68068@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/598209e68068825e2b34f63499f8a715fe407ca9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
index 8745a63f2c92..5279410455f9 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
@@ -27,8 +27,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.pytestCheckHook
   ];
 
-  __structuredAttrs = true;
-
   meta = jrl-cmakemodules.meta // {
     description = "Release scripting tools for JRL CMake modules";
     mainProgram = "jrl-release";
