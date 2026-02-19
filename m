From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] apko: 0.30.22 -> 0.30.26
Date: Thu, 19 Feb 2026 11:49:29 +0000
Message-ID: <492071.patch.6dd642723841@nixpkgs.nixlore.dev>
In-Reply-To: <492071@nixpkgs.nixlore.dev>
References: <492071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492071/commits/6dd64272384155082817d1003b7fe0abe79904f7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chainguard-dev/apko/releases/tag/v0.30.26

https://github.com/chainguard-dev/apko/releases/tag/v0.30.25

https://github.com/chainguard-dev/apko/releases/tag/v0.30.24

https://github.com/chainguard-dev/apko/releases/tag/v0.30.23

diff: https://github.com/chainguard-dev/apko/compare/v0.30.22...v0.30.26
(cherry picked from commit b605dc9c32b0f90bf0a5251aca03528a27273ed7)
---
 pkgs/by-name/ap/apko/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index 12a8094604e6..7f91805ccb6d 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "apko";
-  version = "0.30.22";
+  version = "0.30.26";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = "apko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wHspbxGnTOFF6zKWlW0OjgxmYPdoG2LWUTq2lH7i5Fk=";
+    hash = "sha256-lJV5WyhbMC0L0kNzo/Yv1yWLAFZ69QojRUpamJnbf3U=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-6AP2cf5URe2vVKVYl9O00CbGPXD8Zg1OE8V8rF9+/MI=";
+  vendorHash = "sha256-BXWaXdlqaw2SACFGAebnmeQSWdq/htvWVqXVYcUlLP8=";
 
   nativeBuildInputs = [ installShellFiles ];
 
