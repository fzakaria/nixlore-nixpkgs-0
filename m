From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-viewer: 4.04 -> 4.05
Date: Thu, 05 Nov 2026 00:14:28 +0000
Message-ID: <583390.patch.7cf2c962d913@nixpkgs.nixlore.dev>
In-Reply-To: <583390@nixpkgs.nixlore.dev>
References: <583390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583390/commits/7cf2c962d913346db0173d45fd612dbfff22615d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arunsivaramanneo/gpu-viewer/compare/v4.04...v4.05

Changelog: https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v4.05
---
 pkgs/by-name/gp/gpu-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index 4a8d2301061e..eb632499f8b7 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -29,7 +29,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gpu-viewer";
-  version = "4.04";
+  version = "4.05";
   pyproject = false;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-704G6vCYer+039R9+6vsHLjhsZo+JSKjiM3D66Vk74I=";
+    hash = "sha256-B+tjIDpoItGKTm0R1Yj+hKYZCxncdQP7p6ijOA2EAgM=";
   };
 
   nativeBuildInputs = [
