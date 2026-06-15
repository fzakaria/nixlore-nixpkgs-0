From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dumbpipe: 0.33.0 -> 0.39.0
Date: Mon, 15 Jun 2026 20:45:50 +0000
Message-ID: <532081.patch.2d6a7efdea22@nixpkgs.nixlore.dev>
In-Reply-To: <532081@nixpkgs.nixlore.dev>
References: <532081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532081/commits/2d6a7efdea229e6b14135238ac2d7594e5b0e6af
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- 0.39.0: https://github.com/n0-computer/dumbpipe/compare/v0.38.0...v0.39.0
- 0.38.0: https://github.com/n0-computer/dumbpipe/compare/v0.37.0...v0.38.0
- 0.37.0: https://github.com/n0-computer/dumbpipe/compare/v0.36.0...v0.37.0
- 0.36.0: https://github.com/n0-computer/dumbpipe/compare/v0.35.0...v0.36.0
- 0.35.0: https://github.com/n0-computer/dumbpipe/compare/v0.34.0...v0.35.0
- 0.34.0: https://github.com/n0-computer/dumbpipe/compare/v0.33.0...v0.34.0
---
 pkgs/by-name/du/dumbpipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dumbpipe/package.nix b/pkgs/by-name/du/dumbpipe/package.nix
index 57515cc69043..e3133bcde92d 100644
--- a/pkgs/by-name/du/dumbpipe/package.nix
+++ b/pkgs/by-name/du/dumbpipe/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dumbpipe";
-  version = "0.33.0";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = "dumbpipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8iubiYZTOCGD7BjqMDnOi3Or1b7cYffL2HBEikUCXF8=";
+    hash = "sha256-AoWWFlMjo1bZUq5RY4gjpEMydULHaCKSSxBh45a7pdI=";
   };
 
-  cargoHash = "sha256-nc/xGi+9kX9OAGLs2uTHMp8Z9+6DLKTvVki2RgNAUV0=";
+  cargoHash = "sha256-je2/GjCCDymYGhho6yf7SNQ3YkLCLQ5nEqHPNdDXjbQ=";
 
   __darwinAllowLocalNetworking = true;
 
