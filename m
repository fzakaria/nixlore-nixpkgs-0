From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoscan: 0.3.6 -> 0.4.0
Date: Sun, 29 Nov 2026 03:42:13 +0000
Message-ID: <594870.patch.2d5981855209@nixpkgs.nixlore.dev>
In-Reply-To: <594870@nixpkgs.nixlore.dev>
References: <594870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594870/commits/2d598185520995bd42193ca04655954bf21e4b5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoscan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoscan/package.nix b/pkgs/by-name/pr/protoscan/package.nix
index eaff9bd7ac27..b5389252c8c0 100644
--- a/pkgs/by-name/pr/protoscan/package.nix
+++ b/pkgs/by-name/pr/protoscan/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "protoscan";
-  version = "0.3.6";
+  version = "0.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "prototools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PTOmgGRMhMrss2HBwgLp7ub7uNVncNVkT63W+7wqk3U=";
+    hash = "sha256-zE8jDoPISjJg56cRjs0LJDDBQv9dWYAryg29RpZLsZU=";
   };
 
-  cargoHash = "sha256-aHobnBJJWsMem2oehd8pNwlrXHdjnY/it20mGK9+N2s=";
+  cargoHash = "sha256-0r9goxXjNTPSdktSC7moIg39okYVFwEpoKwmSfQV23U=";
 
   cargoBuildFlags = [
     "-p"
