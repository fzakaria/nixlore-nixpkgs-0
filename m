From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: 16.2.0 -> 17.0.0
Date: Tue, 27 Oct 2026 10:16:45 +0000
Message-ID: <579611.patch.edeb0bbe5799@nixpkgs.nixlore.dev>
In-Reply-To: <579611@nixpkgs.nixlore.dev>
References: <579611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579611/commits/edeb0bbe5799ce83c0b109326c25d8171b2711ef
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/cli/compare/v16.2.0...v17.0.0

Changelog: https://github.com/fastly/cli/blob/v17.0.0/CHANGELOG.md
---
 pkgs/by-name/fa/fastly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index a92a0c34ee78..68926b2502d3 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fastly";
-  version = "16.2.0";
+  version = "17.0.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UCk12PYpY/dnP8HvO5UB4RH3zmaYu+gc/bz62+9fJ7o=";
+    hash = "sha256-wPrj4sPLEHavGIBFhPEaSNjEY+f7t5BjsbIFc6rz0JA=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/fastly" ];
 
-  vendorHash = "sha256-LaWk1RIoVoOOaZ6QG2Zw4corUffi91bMOSfsRt0L/ZM=";
+  vendorHash = "sha256-/MzvbmCScuPfS9ZJ+WlbGcnIF0L1CgWsgDblRjbZcNM=";
 
   nativeBuildInputs = [
     installShellFiles
