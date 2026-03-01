From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpx: 0.1.3 -> 0.1.4
Date: Sun, 01 Mar 2026 21:59:17 +0000
Message-ID: <495623.patch.429a620fa6ee@nixpkgs.nixlore.dev>
In-Reply-To: <495623@nixpkgs.nixlore.dev>
References: <495623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495623/commits/429a620fa6eeb84c32c3bbc75719f6c9ac24503f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpx/package.nix b/pkgs/by-name/cp/cpx/package.nix
index c73a80be3dca..6273afc48026 100644
--- a/pkgs/by-name/cp/cpx/package.nix
+++ b/pkgs/by-name/cp/cpx/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cpx";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "11happy";
     repo = "cpx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tZ9NQUwnbONpJ59ByvgHESqqBWz6RaPgY6842VuAlL0=";
+    hash = "sha256-1TjUlV0l4JnSSmmCprEy6wT1v7RPdsuhrnuKbkHiMkw=";
   };
 
-  cargoHash = "sha256-atEB43eB8btQfMXPTCfsZ6bbAUIPzF8lUELx0Rdul84=";
+  cargoHash = "sha256-zc2R9cm/dDJqDVp2osLXxY0O0MK6gLVG0bxt40bl9wY=";
 
   doInstallCheck = true;
 
