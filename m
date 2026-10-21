From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] cosmic-viewer: 1.10.0 -> 1.11.0
Date: Wed, 21 Oct 2026 20:53:42 +0000
Message-ID: <577012.patch.47f427edc2da@nixpkgs.nixlore.dev>
In-Reply-To: <577012@nixpkgs.nixlore.dev>
References: <577012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577012/commits/47f427edc2dae6eae1c096a4e8a762f3e3598ff4
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-viewer/compare/epoch-1.10.0...epoch-1.11.0
---
 pkgs/by-name/co/cosmic-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 556d31d8bee7..8916902ca368 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-viewer";
-  version = "1.10.0";
+  version = "1.11.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-viewer";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-k81AVE8KP6bRu4NBtFFmNELiM74bIAbOmAkAIHvfPyM=";
+    hash = "sha256-HR/GQT8RbLBdT/jY1XgaUPaVeUJYx8SfhjuwLV+CSOo=";
   };
 
-  cargoHash = "sha256-KQUfeVp8I20ie8Nl4izWlSLN26AJEbsgWSDITxAOxLg=";
+  cargoHash = "sha256-fUtTCA5a3kn3O8O2aUoUA+23Yz3ynSIiDqxWPnDLi7o=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
