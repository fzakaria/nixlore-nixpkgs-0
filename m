From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brutecraber: 0.9.0 -> 0.10.0
Date: Sat, 24 Oct 2026 16:13:24 +0000
Message-ID: <578368.patch.c1c4c92053c1@nixpkgs.nixlore.dev>
In-Reply-To: <578368@nixpkgs.nixlore.dev>
References: <578368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578368/commits/c1c4c92053c151801822e41b47892a00d770b194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutecraber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brutecraber/package.nix b/pkgs/by-name/br/brutecraber/package.nix
index 5fffc6a2d796..a53ddd1f76bb 100644
--- a/pkgs/by-name/br/brutecraber/package.nix
+++ b/pkgs/by-name/br/brutecraber/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brutecraber";
-  version = "0.9.0";
+  version = "0.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Erikgavs";
     repo = "brutecraber";
     tag = finalAttrs.version;
-    hash = "sha256-rTSusRTh+7pPnKdhfyLMAFhsFcQkfFlYUxRJeulv0Ho=";
+    hash = "sha256-2NbSqLa9+NIkdmiuSsX243xoZXc5DL1canlC/31nWXU=";
   };
 
-  cargoHash = "sha256-b+LrTAW21To7UZC+Rh3NkDGDCrXgiOHUkhE7OFJsBHs=";
+  cargoHash = "sha256-+jBNcwgR+HNzfDZ+SBFl+zmQgGJpl7ZyQzBRrDpZmPU=";
 
   buildInputs = [ ocl-icd ];
 
