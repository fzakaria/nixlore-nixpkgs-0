From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rendercanvas: 2.7.2 -> 3.1.1
Date: Fri, 06 Nov 2026 09:03:16 +0000
Message-ID: <583932.patch.c38302577b13@nixpkgs.nixlore.dev>
In-Reply-To: <583932@nixpkgs.nixlore.dev>
References: <583932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583932/commits/c38302577b138c775b60452e387dbf31f7c34c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rendercanvas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index d048419cbee9..449ce8d02c64 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -18,14 +18,14 @@
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.7.2";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-ht9oFB1pQu+NGQ7CIE+5iWM6NSd8gpgrSgeclGDZJDs=";
+    hash = "sha256-SXArifLcd8sAvUL9FLy2WTTDRXNJAlty5moPfRfjV0o=";
   };
 
   postPatch = ''
