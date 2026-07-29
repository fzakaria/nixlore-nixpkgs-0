From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.npe2: 0.8.1 -> 0.10.0
Date: Wed, 29 Jul 2026 00:52:40 +0000
Message-ID: <546898.patch.d642ac642057@nixpkgs.nixlore.dev>
In-Reply-To: <546898@nixpkgs.nixlore.dev>
References: <546898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546898/commits/d642ac64205753b0d030f54bd9601da4777bdd9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/npe2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/npe2/default.nix b/pkgs/development/python-modules/npe2/default.nix
index 6a7eb8a31bce..35e9b92230d0 100644
--- a/pkgs/development/python-modules/npe2/default.nix
+++ b/pkgs/development/python-modules/npe2/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "npe2";
-  version = "0.8.1";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "npe2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cR7hf5v+RgcENY3rSHnOB4E/TONVYvHKS5i3Kv1Sbuc=";
+    hash = "sha256-/yNndjCwPhYeH+oLG7hKTjJkGl5ySic4Uy9+18VEfVs=";
   };
 
   build-system = [
