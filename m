From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirimod: 0-unstable-2026-10-23 -> 0-unstable-2026-11-13
Date: Wed, 18 Nov 2026 07:02:08 +0000
Message-ID: <589777.patch.29e418c7aa61@nixpkgs.nixlore.dev>
In-Reply-To: <589777@nixpkgs.nixlore.dev>
References: <589777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589777/commits/29e418c7aa614f13ea1dbd84f7d341955d62e1f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirimod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
index 59e878f6fb47..12d7db60a6ce 100644
--- a/pkgs/by-name/ni/nirimod/package.nix
+++ b/pkgs/by-name/ni/nirimod/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "nirimod";
-  version = "0-unstable-2026-10-23";
+  version = "0-unstable-2026-11-13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "srinivasr";
     repo = "nirimod";
-    rev = "c308b066a0e8b828de9a58c7b952598f30e989ea";
-    hash = "sha256-Sv0kw4ALRySWoskJygbaV4DucWaGhbjVOXHWw5w5glo=";
+    rev = "cacb543eabeb09f5a43a48cc764001294e3903b6";
+    hash = "sha256-L0QZoMtwhpEXYtKU4N5tQgtBWSqzyo6U0D0FrJmZcgQ=";
   };
 
   build-system = [ python3Packages.hatchling ];
