From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtrx: add myself as maintainer
Date: Wed, 03 Dec 2025 00:44:57 +0000
Message-ID: <467330.patch.a232987cca7d@nixpkgs.nixlore.dev>
In-Reply-To: <467330@nixpkgs.nixlore.dev>
References: <467330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467330/commits/a232987cca7de8508d5aaf90a14240e31ace1cd8
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- i use the package daily, for the last 2 years or so
- i've contributed upstream
  - see: <https://github.com/dtrx-py/dtrx/pull/62>
- i've reviewed & merged r-ryantm bumps to this package
  - see: <https://github.com/NixOS/nixpkgs/pull/459951>
---
 pkgs/by-name/dt/dtrx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index 0ba6669a723a..9bc96a9da0bc 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -64,11 +64,11 @@ python3Packages.buildPythonApplication rec {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Do The Right Extraction: A tool for taking the hassle out of extracting archives";
     homepage = "https://github.com/dtrx-py/dtrx";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ colinsane ];
     mainProgram = "dtrx";
   };
 }
