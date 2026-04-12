From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: 11.0.0 -> 11.0.1
Date: Sun, 12 Apr 2026 18:38:44 +0000
Message-ID: <509339.patch.f7dd528fc153@nixpkgs.nixlore.dev>
In-Reply-To: <509339@nixpkgs.nixlore.dev>
References: <509339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509339/commits/f7dd528fc15391950f927a16754226188fe4e631
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrismLauncher/PrismLauncher/compare/11.0.0...11.0.1

Changelog: https://github.com/PrismLauncher/PrismLauncher/releases/tag/11.0.1
(cherry picked from commit 8bbc3093a56aca9139036b4d2fdc417ce5dde9b5)
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index ab133a3fa319..76d03dc04516 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prismlauncher-unwrapped";
-  version = "11.0.0";
+  version = "11.0.1";
 
   src = fetchFromGitHub {
     owner = "PrismLauncher";
     repo = "PrismLauncher";
     tag = finalAttrs.version;
-    hash = "sha256-hjl0GUmAwcxqGMhvrHux4kWfOZWJvDV+SqOhyYwsO6o=";
+    hash = "sha256-5OMDvGEVbF317gzq8w0LasecrEga1gkmSQ6FwwL7AOc=";
   };
 
   postUnpack = ''
