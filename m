From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-fast-build: 2.0.4 -> 2.1.0
Date: Thu, 19 Nov 2026 09:16:39 +0000
Message-ID: <590293.patch.e7b3a5e714ad@nixpkgs.nixlore.dev>
In-Reply-To: <590293@nixpkgs.nixlore.dev>
References: <590293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590293/commits/e7b3a5e714adb5e756b8ad72ffaa96c6580f0275
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/nix-fast-build/compare/2.0.4...2.1.0

Changelog: https://github.com/Mic92/nix-fast-build/releases/tag/2.1.0
---
 pkgs/by-name/ni/nix-fast-build/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
index ba1d0630e541..60050a291ea8 100644
--- a/pkgs/by-name/ni/nix-fast-build/package.nix
+++ b/pkgs/by-name/ni/nix-fast-build/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nix-fast-build";
-  version = "2.0.4";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nix-fast-build";
     tag = finalAttrs.version;
-    hash = "sha256-sc/NZIHkRhgyAzK8Xn6G++vGrl/Uf7QHh+J5fnZ/o4s=";
+    hash = "sha256-W356WzCAIrkCq8nQeZHpg541uA3drlotn0KarZTgXOc=";
   };
 
   build-system = [ python3Packages.setuptools ];
