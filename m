From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: 17.0.0 -> 17.1.0
Date: Thu, 12 Nov 2026 18:15:45 +0000
Message-ID: <587297.patch.b8d6e66b13ab@nixpkgs.nixlore.dev>
In-Reply-To: <587297@nixpkgs.nixlore.dev>
References: <587297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587297/commits/b8d6e66b13ab27882cc8fab5b3fd4ef6623b28d0
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/cli/compare/v17.0.0...v17.1.0

Changelog: https://github.com/fastly/cli/blob/v17.1.0/CHANGELOG.md
---
 pkgs/by-name/fa/fastly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index 68926b2502d3..2c3f97f4e649 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fastly";
-  version = "17.0.0";
+  version = "17.1.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wPrj4sPLEHavGIBFhPEaSNjEY+f7t5BjsbIFc6rz0JA=";
+    hash = "sha256-6Bhulcf6skiMmV7ait1Hh85R54dHFpFG/L2gg2BO+RA=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/fastly" ];
 
-  vendorHash = "sha256-/MzvbmCScuPfS9ZJ+WlbGcnIF0L1CgWsgDblRjbZcNM=";
+  vendorHash = "sha256-I5w3gCIw7wW+LvmnnAAg97PaIDs+pvHG4wa/JFgbaIU=";
 
   nativeBuildInputs = [
     installShellFiles
