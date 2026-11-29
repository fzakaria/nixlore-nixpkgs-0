From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] cosmic-viewer: 1.11.0 -> 1.12.0
Date: Sun, 29 Nov 2026 00:09:48 +0000
Message-ID: <594799.patch.5de45a1928a3@nixpkgs.nixlore.dev>
In-Reply-To: <594799@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799/commits/5de45a1928a301e6c0fdc411fc56bd92857a3d32
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-viewer/compare/epoch-1.11.0...epoch-1.12.0
---
 pkgs/by-name/co/cosmic-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 8916902ca368..2d70352c6eec 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-viewer";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-viewer";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-HR/GQT8RbLBdT/jY1XgaUPaVeUJYx8SfhjuwLV+CSOo=";
+    hash = "sha256-AZ1ZJcwDFoU/FiXJKP0rjBLO76xdtUBo1W7i1TwsH68=";
   };
 
-  cargoHash = "sha256-fUtTCA5a3kn3O8O2aUoUA+23Yz3ynSIiDqxWPnDLi7o=";
+  cargoHash = "sha256-h7cPpTZAgvKslsvuuVFTxZflKiNMqrZjhAVGI/VGebk=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
