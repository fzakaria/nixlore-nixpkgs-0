From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trajan: 1.0.0 -> 1.0.2
Date: Thu, 12 Mar 2026 17:37:32 +0000
Message-ID: <499324.patch.2290177ed27b@nixpkgs.nixlore.dev>
In-Reply-To: <499324@nixpkgs.nixlore.dev>
References: <499324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499324/commits/2290177ed27bc2485be35be765c5d4ed3b185155
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/trajan/compare/v1.0.0...v1.0.2

Changelog: https://github.com/praetorian-inc/trajan/releases/tag/vrefs/tags/v1.0.2
---
 pkgs/by-name/tr/trajan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trajan/package.nix b/pkgs/by-name/tr/trajan/package.nix
index 0c15022131fb..572dd08ab7a0 100644
--- a/pkgs/by-name/tr/trajan/package.nix
+++ b/pkgs/by-name/tr/trajan/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trajan";
-  version = "1.0.0";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "trajan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ji4IkImpDRQr8BuJCIqRfxyEWFD3Ux99D5lP3ALt+OQ=";
+    hash = "sha256-a6LnK10obwZ/shMKNn32aEOQw9YDOBa/U4oiE2sPTXs=";
   };
 
-  vendorHash = "sha256-Vr9MkEJZOIrryhGOWrUq76J8B7+2bzf5BOV4omVDIY8=";
+  vendorHash = "sha256-xJdfYpVjpkyKlSPeQZ6SlNuq4ckyLw0kA66LXweS1dU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
