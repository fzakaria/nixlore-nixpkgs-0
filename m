From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.7.0 -> 2.8.0
Date: Mon, 07 Dec 2026 20:37:40 +0000
Message-ID: <598918.patch.2c593ed7c9a1@nixpkgs.nixlore.dev>
In-Reply-To: <598918@nixpkgs.nixlore.dev>
References: <598918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598918/commits/2c593ed7c9a1a3054a8460ed9bdf30e22a07c762
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.7.0...v2.8.0

Changelog: https://github.com/hexpm/hex/releases/tag/v2.8.0
---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 1a467dafc2e3..e2327a8a852e 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -7,13 +7,13 @@
 
 buildMix (finalAttrs: {
   name = "hex";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "hexpm";
     repo = "hex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6KZCiU+Loypar3z/Iy5A1FDxuvtqlXUKtC7Iy54wUTU=";
+    hash = "sha256-5wS9BasmD+L5AVIzy8V3mZQnwgtzrxq+gEwz3S8VGh4=";
   };
 
   # Hex must bootstrap without depending on itself.
