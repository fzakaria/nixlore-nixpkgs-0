From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: 17.3.0 -> 18.0.0
Date: Thu, 10 Dec 2026 16:09:43 +0000
Message-ID: <600395.patch.cd1a1b8c33d7@nixpkgs.nixlore.dev>
In-Reply-To: <600395@nixpkgs.nixlore.dev>
References: <600395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600395/commits/cd1a1b8c33d74d01ea7c7b226ad6dd02ecfdb3a3
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/cli/compare/v17.3.0...v18.0.0

Changelog: https://github.com/fastly/cli/blob/v18.0.0/CHANGELOG.md
---
 pkgs/by-name/fa/fastly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index 35f2b1fb6fdf..3cfe7ba46bd1 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fastly";
-  version = "17.3.0";
+  version = "18.0.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hJPFqIBvU6TYXFMi9nPhg7xQnBLM1enQ99R/zeFU1HA=";
+    hash = "sha256-7Fq/8Zxfc3oLTAMK9/kPGiXadj1IG1GfjyQl0uFdWTM=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/fastly" ];
 
-  vendorHash = "sha256-lP9ErGeT+d6T1mS1SpoiMyc/0wbEKBR/Ei55IIK4S68=";
+  vendorHash = "sha256-zSThlJRSgj43ljl/nwYl22CigK48aymuKs7Mzrk2sd0=";
 
   nativeBuildInputs = [
     installShellFiles
