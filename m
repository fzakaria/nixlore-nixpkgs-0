From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: 1.32.0 -> 1.33.1
Date: Mon, 23 Nov 2026 10:03:32 +0000
Message-ID: <592052.patch.4c445ff9b216@nixpkgs.nixlore.dev>
In-Reply-To: <592052@nixpkgs.nixlore.dev>
References: <592052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592052/commits/4c445ff9b21675b2babe42a731f6ee7a39e9c391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85e2d4508135afbb28dcf8dc2e018393113713f3)
---
 pkgs/by-name/zi/zizmor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index e2e0c59ca721..4ebc51acc736 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -11,16 +11,16 @@
 
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zizmor";
-  version = "1.32.0";
+  version = "1.33.1";
 
   src = fetchFromGitHub {
     owner = "zizmorcore";
     repo = "zizmor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wBBMF6FNwzlJiVag5tE64YnDf5Se+J5kJ/beVfg9H/Q=";
+    hash = "sha256-3XRSwP+uuRTlJWmpf+LzpmtgxG9LlL20Q38k/uoYuv4=";
   };
 
-  cargoHash = "sha256-b7tcTvECEFb1fBVSo6y+NL4YognKuOBjAVMIyrCXZGQ=";
+  cargoHash = "sha256-/vECumn81Dw0R6Q7hpB44HLUHH70+MPaxb06wzMhThQ=";
 
   buildInputs = [
     rust-jemalloc-sys
