From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coffea: 2025.10.2 -> 2025.11.0
Date: Fri, 07 Nov 2025 10:45:02 +0000
Message-ID: <459424.patch.86a379258b03@nixpkgs.nixlore.dev>
In-Reply-To: <459424@nixpkgs.nixlore.dev>
References: <459424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459424/commits/86a379258b0350aa54e15a63d78648d8c33502f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/v2025.10.2...v2025.11.0

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2025.11.0
---
 pkgs/development/python-modules/coffea/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 32524ca40c76..55a37b4ff4cb 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -18,6 +18,7 @@
   dask-histogram,
   fsspec,
   hist,
+  ipywidgets,
   lz4,
   matplotlib,
   mplhep,
@@ -27,6 +28,7 @@
   pandas,
   pyarrow,
   requests,
+  rich,
   scipy,
   toml,
   tqdm,
@@ -42,14 +44,14 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2025.10.2";
+  version = "2025.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CoffeaTeam";
     repo = "coffea";
     tag = "v${version}";
-    hash = "sha256-vTTjdffQHzKnU41rW5XYTD7C4pH2fxhSy8mfKGMZbLc=";
+    hash = "sha256-vv1eHb8vt4nxdnpLmE0J5g/3oYmcoIykKCuOcQoxA60=";
   };
 
   build-system = [
@@ -72,6 +74,7 @@ buildPythonPackage rec {
     dask-histogram
     fsspec
     hist
+    ipywidgets
     lz4
     matplotlib
     mplhep
@@ -81,6 +84,7 @@ buildPythonPackage rec {
     pandas
     pyarrow
     requests
+    rich
     scipy
     toml
     tqdm
