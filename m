From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polarity: 0-unstable-2026-05-20 -> latest-unstable-2026-08-10
Date: Tue, 02 Jun 2026 05:45:35 +0000
Message-ID: <526985.patch.be609d9dd836@nixpkgs.nixlore.dev>
In-Reply-To: <526985@nixpkgs.nixlore.dev>
References: <526985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526985/commits/be609d9dd8369884bc6d84af092abaa1d2b3b5f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polarity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
index 5537b7523aef..cd2d84447b55 100644
--- a/pkgs/by-name/po/polarity/package.nix
+++ b/pkgs/by-name/po/polarity/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polarity";
-  version = "0-unstable-2026-05-20";
+  version = "latest-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "polarity-lang";
     repo = "polarity";
-    rev = "522f7a7b70608cda6ce3207c81d26bef17b0cdf9";
-    hash = "sha256-o2+tOrWr8Rjy+r05PX9C6qtx70HDyhWlvza2Ssw15mk=";
+    rev = "2d8ad195effd61daa95e97aa3d1e172eefca5e9a";
+    hash = "sha256-EagBLOqLrTKwCR/yQ5docjq2VFD1u907haQqs9bPM6M=";
   };
 
   cargoHash = "sha256-7vBLZwUpZ/LQ4MO1JZhpErFvh5EQyS+7IN1U5wyAP/E=";
