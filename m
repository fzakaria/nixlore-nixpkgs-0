From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage_2: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 02:02:57 +0000
Message-ID: <593393.patch.bd783f669caf@nixpkgs.nixlore.dev>
In-Reply-To: <593393@nixpkgs.nixlore.dev>
References: <593393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593393/commits/bd783f669caf7b7e8ac62f6519f5a7e785a4a872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v2.6.0
(cherry picked from commit 6927c1f8717c72503b9090db6ada6277336d4e76)
---
 pkgs/by-name/ga/garage_2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
index 2cb70c52998a..93b26ac0b11e 100644
--- a/pkgs/by-name/ga/garage_2/package.nix
+++ b/pkgs/by-name/ga/garage_2/package.nix
@@ -15,17 +15,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "garage";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitea {
     domain = "git.deuxfleurs.fr";
     owner = "Deuxfleurs";
     repo = "garage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5jWgH+hi0Ouqszapw00KOBHFjxlV/y4T7IB22IRaEHE=";
+    hash = "sha256-Tabc1LHCY5vAmRba5YsOPh+bKhU+Xn8Fc3LUdVgIuFE=";
   };
 
-  cargoHash = "sha256-xk1lMNnGp4qWK7BvgdUKIvc+cR5HDw0GFfV6q64yMso=";
+  cargoHash = "sha256-CHOpkA4JZX9ZxLScKW3XsGVp4zFBXHFXmUFcY07tRJg=";
 
   nativeBuildInputs = [
     installShellFiles
