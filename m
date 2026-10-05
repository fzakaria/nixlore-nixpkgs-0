From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athens: 0.18.1 -> 0.19.2
Date: Mon, 05 Oct 2026 15:49:58 +0000
Message-ID: <570556.patch.6548170d9e69@nixpkgs.nixlore.dev>
In-Reply-To: <570556@nixpkgs.nixlore.dev>
References: <570556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570556/commits/6548170d9e693e6a3322813cdcf82a8f1b853b24
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/at/athens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
index ce27c7a7ee28..fb01fa56bb08 100644
--- a/pkgs/by-name/at/athens/package.nix
+++ b/pkgs/by-name/at/athens/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "athens";
-  version = "0.18.1";
+  version = "0.19.2";
 
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "gomods";
       repo = "athens";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-msn/Kwwm8vdW25dSaax3dsCnCvwvsagaD/6KkqXL5dA=";
+      hash = "sha256-e1vV3foK9fiJeTcYcgrNUnXB3Zo6XRq9HwVnY3OuIe0=";
     };
     # Trim the patch version, not needed anyway.
     postPatch = ''
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-9DiDSR9M25F9rQSLy671V6SopicnDizpWdL+Zd4M5A0=";
+  vendorHash = "sha256-v1uJXiOeU4OtVHPFUgI7Lhu/AQqRcrSAH1VYo1d6EIQ=";
 
   env.CGO_ENABLED = "0";
   ldflags = [
