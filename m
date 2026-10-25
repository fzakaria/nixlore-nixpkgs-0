From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clean-all: 0.6.5 -> 0.6.6
Date: Sun, 25 Oct 2026 15:19:38 +0000
Message-ID: <578852.patch.9304b48b84fc@nixpkgs.nixlore.dev>
In-Reply-To: <578852@nixpkgs.nixlore.dev>
References: <578852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578852/commits/9304b48b84fcc6273a14a90c8b4e8a2fee8674a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-clean-all/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-clean-all/package.nix b/pkgs/by-name/ca/cargo-clean-all/package.nix
index 52eec10ae4c8..12d7143c6195 100644
--- a/pkgs/by-name/ca/cargo-clean-all/package.nix
+++ b/pkgs/by-name/ca/cargo-clean-all/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-clean-all";
-  version = "0.6.5";
+  version = "0.6.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dnlmlr";
     repo = "cargo-clean-all";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CJzjw/g0Ap7TKC2m+bVlH+/iCUOQITmE6HGvrNzWQ3o=";
+    hash = "sha256-RPDxeoUoAXNFh2ZabHigmwlztyRG9l9zez1UulrtNyo=";
   };
 
-  cargoHash = "sha256-9Qv2/XacE82AtZCZS5vtSeVdnD6Ugs+Qn/EVevMndQM=";
+  cargoHash = "sha256-s/xOS86ncB3gxGiZIXantF/ID/LhpMEkmtD0r8E1/bA=";
 
   meta = {
     description = "Fast recursive detection and cleaning of rust projects with interactive TUI and filters";
