From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pedantix: 1.1.0 -> 1.2.1
Date: Wed, 02 Sep 2026 16:21:24 +0000
Message-ID: <559199.patch.44900b88906b@nixpkgs.nixlore.dev>
In-Reply-To: <559199@nixpkgs.nixlore.dev>
References: <559199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559199/commits/44900b88906b01dc6a8874c4c091c3f724c241dc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Swarsel/pedantix/compare/v1.1.0...v1.2.1

Changelog: https://github.com/Swarsel/pedantix/releases/tag/v1.2.1
---
 pkgs/by-name/pe/pedantix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pedantix/package.nix b/pkgs/by-name/pe/pedantix/package.nix
index bc2d6ff37d30..1d17344d7674 100644
--- a/pkgs/by-name/pe/pedantix/package.nix
+++ b/pkgs/by-name/pe/pedantix/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pedantix";
-  version = "1.1.0";
+  version = "1.2.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Swarsel";
     repo = "pedantix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6NwpoqHkMMnqDkoJGbjZ47PUx+M4yYDcN5HiTKscw7E=";
+    hash = "sha256-WqCiIOFaVZ6+pVBF+fIZlOEb4N+cHCJZBPQ8Rj2OEh0=";
   };
 
-  cargoHash = "sha256-6U9rnWTVsO1DPp1cEBkRLHjJKcbgNEqXSvzWUC8tWZQ=";
+  cargoHash = "sha256-ay4rANqOby+/VM+JWbXcd0JQCcZuv8TjZv3d9vcFgfI=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
