From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.setupmeta: 3.9.0 -> 4.0.0
Date: Wed, 28 Oct 2026 06:41:45 +0000
Message-ID: <579944.patch.ec7db527ecd1@nixpkgs.nixlore.dev>
In-Reply-To: <579944@nixpkgs.nixlore.dev>
References: <579944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579944/commits/ec7db527ecd1bc951c010fc84d2de228f3b24c80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setupmeta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index 808732dcfd85..06f7d65ed9a0 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "setupmeta";
-  version = "3.9.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codrsquad";
     repo = "setupmeta";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ONl+hFvMkUmPbzbeduCrqidGrKZvbWE0wTvaZMhs64w=";
+    hash = "sha256-aTSb6wy272Rt3axxG/4gidY515G6g4sQWzBZ31qH9jA=";
   };
 
   postPatch = ''
