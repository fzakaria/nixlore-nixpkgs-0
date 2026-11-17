From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: 17.1.0 -> 17.2.0
Date: Tue, 17 Nov 2026 22:45:54 +0000
Message-ID: <589668.patch.3e4708487529@nixpkgs.nixlore.dev>
In-Reply-To: <589668@nixpkgs.nixlore.dev>
References: <589668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589668/commits/3e4708487529703bb4eac81358309d1f0f8c2fba
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/cli/compare/v17.1.0...v17.2.0

Changelog: https://github.com/fastly/cli/blob/v17.2.0/CHANGELOG.md
---
 pkgs/by-name/fa/fastly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index 2c3f97f4e649..2ed954389e11 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fastly";
-  version = "17.1.0";
+  version = "17.2.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Bhulcf6skiMmV7ait1Hh85R54dHFpFG/L2gg2BO+RA=";
+    hash = "sha256-fw4O1GhU+5ESNO9kEwWdZMV+Ho+g/NlKmKKliocyPxA=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/fastly" ];
 
-  vendorHash = "sha256-I5w3gCIw7wW+LvmnnAAg97PaIDs+pvHG4wa/JFgbaIU=";
+  vendorHash = "sha256-0pY87lieJWDeeb4wo1lpU+1P+cH/wUMEh0QNVB+FpRw=";
 
   nativeBuildInputs = [
     installShellFiles
