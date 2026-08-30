From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupyter-themes: change pname to jupyterthemes to fix metadata check
Date: Sun, 30 Aug 2026 12:03:08 +0000
Message-ID: <557993.patch.1db2471c338a@nixpkgs.nixlore.dev>
In-Reply-To: <557993@nixpkgs.nixlore.dev>
References: <557993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557993/commits/1db2471c338a448cdda7c256d96c40f9c7cfebf3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

importlib.metadata.PackageNotFoundError: No package metadata was found
for jupyter-themes
---
 pkgs/development/python-modules/jupyter-themes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyter-themes/default.nix b/pkgs/development/python-modules/jupyter-themes/default.nix
index b1ed3c7c944f..2692c183f093 100644
--- a/pkgs/development/python-modules/jupyter-themes/default.nix
+++ b/pkgs/development/python-modules/jupyter-themes/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  pname = "jupyter-themes";
+  pname = "jupyterthemes";
   version = "0.20.0";
   pyproject = true;
 
