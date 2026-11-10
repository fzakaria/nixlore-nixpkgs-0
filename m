From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.npe2: 0.10.0 -> 0.10.2
Date: Tue, 10 Nov 2026 00:09:50 +0000
Message-ID: <585792.patch.390a25727ab1@nixpkgs.nixlore.dev>
In-Reply-To: <585792@nixpkgs.nixlore.dev>
References: <585792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585792/commits/390a25727ab14d1a6bfc9a392556cecd84d97b2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/npe2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/npe2/default.nix b/pkgs/development/python-modules/npe2/default.nix
index e84e6ba998dd..9778f271054e 100644
--- a/pkgs/development/python-modules/npe2/default.nix
+++ b/pkgs/development/python-modules/npe2/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "npe2";
-  version = "0.10.0";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "npe2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/yNndjCwPhYeH+oLG7hKTjJkGl5ySic4Uy9+18VEfVs=";
+    hash = "sha256-p1mCAF0GoNH3hE1nslWdlXJ6v98/qZbPolPVKlza94g=";
   };
 
   build-system = [
