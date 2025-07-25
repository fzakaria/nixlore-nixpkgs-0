From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coffea: 2025.7.1 -> 2025.7.2
Date: Fri, 25 Jul 2025 17:27:55 +0000
Message-ID: <428399.patch.ce7abcc441ad@nixpkgs.nixlore.dev>
In-Reply-To: <428399@nixpkgs.nixlore.dev>
References: <428399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428399/commits/ce7abcc441ad5221c45cf1b8ed7520e0b406ae49
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/refs/tags/v2025.7.1...refs/tags/v2025.7.2

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2025.7.2
---
 pkgs/development/python-modules/coffea/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 5dfe3823ea07..e775c6d2b30a 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -16,7 +16,6 @@
   dask,
   dask-awkward,
   dask-histogram,
-  fsspec-xrootd,
   hist,
   lz4,
   matplotlib,
@@ -42,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2025.7.1";
+  version = "2025.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CoffeaTeam";
     repo = "coffea";
     tag = "v${version}";
-    hash = "sha256-GtofpITO9QcwFcKyVTz7clquJy2tBTlkf3IR1cXlklM=";
+    hash = "sha256-MSCJRjw4bbQQAA39fOQAJ9qfRXO/hUrLeXZMRVGd2Zc=";
   };
 
   build-system = [
@@ -70,7 +69,6 @@ buildPythonPackage rec {
     dask
     dask-awkward
     dask-histogram
-    fsspec-xrootd
     hist
     lz4
     matplotlib
