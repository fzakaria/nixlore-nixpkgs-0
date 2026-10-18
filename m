From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.npe2: 0.8.1 -> 0.10.0
Date: Sun, 18 Oct 2026 12:53:55 +0000
Message-ID: <575599.patch.15b82bcb829a@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/15b82bcb829a6f1ccdadc59114fac8fe188a57ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/napari/npe2/compare/v0.8.1...v0.10.0

Changelog: https://github.com/napari/npe2/releases/tag/v0.10.0
---
 pkgs/development/python-modules/npe2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/npe2/default.nix b/pkgs/development/python-modules/npe2/default.nix
index 6a7eb8a31bce..e84e6ba998dd 100644
--- a/pkgs/development/python-modules/npe2/default.nix
+++ b/pkgs/development/python-modules/npe2/default.nix
@@ -15,7 +15,6 @@
   pydantic-extra-types,
   pyyaml,
   rich,
-  tomli,
   tomli-w,
   typer,
 
@@ -34,14 +33,14 @@
 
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
@@ -57,7 +56,6 @@ buildPythonPackage (finalAttrs: {
     pydantic-extra-types
     pyyaml
     rich
-    tomli
     tomli-w
     typer
   ];
