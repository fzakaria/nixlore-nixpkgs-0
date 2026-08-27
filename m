From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athens: 0.18.0 -> 0.18.1
Date: Thu, 27 Aug 2026 09:56:01 +0000
Message-ID: <556992.patch.222c536e2dba@nixpkgs.nixlore.dev>
In-Reply-To: <556992@nixpkgs.nixlore.dev>
References: <556992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556992/commits/222c536e2dbad91247f3fd88b78ca214b69ebec9
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/at/athens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
index 5083ba23fcfe..cd147b100d2d 100644
--- a/pkgs/by-name/at/athens/package.nix
+++ b/pkgs/by-name/at/athens/package.nix
@@ -10,14 +10,14 @@
 
 buildGo126Module (finalAttrs: {
   pname = "athens";
-  version = "0.18.0";
+  version = "0.18.1";
 
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "gomods";
       repo = "athens";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-sFNxAG0hIxsoKCuef/ROy2MOjA7iC5ehXRvnUr20U0Y=";
+      hash = "sha256-msn/Kwwm8vdW25dSaax3dsCnCvwvsagaD/6KkqXL5dA=";
     };
     # Trim the patch version, not needed anyway.
     postPatch = ''
@@ -25,7 +25,7 @@ buildGo126Module (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-nTkrma32+JR+5a5u/XM+EFh9o7YwKMvZJ9cz4evo7Ec=";
+  vendorHash = "sha256-9DiDSR9M25F9rQSLy671V6SopicnDizpWdL+Zd4M5A0=";
 
   env.CGO_ENABLED = "0";
   ldflags = [
