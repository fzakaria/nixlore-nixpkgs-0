From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] gdbgui: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:05 +0000
Message-ID: <571869.patch.c2a818651823@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/c2a8186518233bd7b5edaf93a03a461041dc1277
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbgui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdbgui/package.nix b/pkgs/by-name/gd/gdbgui/package.nix
index ae7e1b01cbe6..83caba33ede6 100644
--- a/pkgs/by-name/gd/gdbgui/package.nix
+++ b/pkgs/by-name/gd/gdbgui/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.15.3.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
