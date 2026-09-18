From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] blueprint-compiler: remove redundant strictDeps
Date: Fri, 18 Sep 2026 16:52:49 +0000
Message-ID: <564651.patch.7990044b3ab4@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/7990044b3ab45dc1ab85c1168cbd6c89f989f3d4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueprint-compiler/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
index a24f48c20be1..7a02ac785559 100644
--- a/pkgs/by-name/bl/blueprint-compiler/package.nix
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -93,8 +93,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     };
   };
 
-  strictDeps = true;
-
   meta = {
     description = "Markup language for GTK user interface files";
     mainProgram = "blueprint-compiler";
