From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nix-fast-build: 2.0.4 -> 2.1.0
Date: Thu, 19 Nov 2026 16:31:58 +0000
Message-ID: <590515.patch.7a01846e0184@nixpkgs.nixlore.dev>
In-Reply-To: <590515@nixpkgs.nixlore.dev>
References: <590515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590515/commits/7a01846e0184d3db1162103ab14ca2c44ab7f5ef
X-GitHub-Login: hatch01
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
