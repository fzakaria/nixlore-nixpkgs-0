From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 1.0.70 -> 1.0.71
Date: Fri, 24 Apr 2026 22:36:59 +0000
Message-ID: <513203.patch.86b6f761f30c@nixpkgs.nixlore.dev>
In-Reply-To: <513203@nixpkgs.nixlore.dev>
References: <513203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513203/commits/86b6f761f30c29d08c3da842357bb2b37bc50049
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exo-explore/exo/compare/v1.0.70...v1.0.71

Changelog: https://github.com/exo-explore/exo/releases/tag/v1.0.71
---
 pkgs/by-name/ex/exo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 81c826cb4ac9..d8acacd3973a 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -18,13 +18,13 @@
   nix-update-script,
 }:
 let
-  version = "1.0.70";
+  version = "1.0.71";
   src = fetchFromGitHub {
     name = "exo";
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-ytxP5x8PyAPVne2c6OIvhdCuF68zffxypXSTlDAFnro=";
+    hash = "sha256-k3jtrJCxLx8nq1R70CtZWFyNVXEa5Ltw0MgdA0qFVXA=";
   };
 
   pyo3-bindings = python3Packages.buildPythonPackage (finalAttrs: {
