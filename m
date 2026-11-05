From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mscerts: 2026.8.28 -> 2026.10.27
Date: Thu, 05 Nov 2026 22:06:35 +0000
Message-ID: <583798.patch.38f4dddd0b8f@nixpkgs.nixlore.dev>
In-Reply-To: <583798@nixpkgs.nixlore.dev>
References: <583798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583798/commits/38f4dddd0b8f3a9cecc167b9e60594534c34c741
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mscerts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mscerts/default.nix b/pkgs/development/python-modules/mscerts/default.nix
index ff8062a4db2d..559dc719bfe9 100644
--- a/pkgs/development/python-modules/mscerts/default.nix
+++ b/pkgs/development/python-modules/mscerts/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mscerts";
-  version = "2026.8.28";
+  version = "2026.10.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ralphje";
     repo = "mscerts";
     tag = finalAttrs.version;
-    hash = "sha256-1ibwzs44ps0bTylG+32W1+3hx121oGpdsZnv8OV6bZs=";
+    hash = "sha256-XK81okmD7ZYNvwVu20kii6zQFLCcMNJ80Lxpm/hjVIs=";
   };
 
   build-system = [ setuptools ];
