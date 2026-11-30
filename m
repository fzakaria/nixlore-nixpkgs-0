From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-resume: 2.14.5 -> 2.15.2
Date: Mon, 30 Nov 2026 14:29:31 +0000
Message-ID: <595587.patch.4dc926892f29@nixpkgs.nixlore.dev>
In-Reply-To: <595587@nixpkgs.nixlore.dev>
References: <595587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595587/commits/4dc926892f29d5bc7863899a72f66d1c77fde90b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angristan/fast-resume/compare/v2.14.5...v2.15.2

Changelog: https://github.com/angristan/fast-resume/blob/v2.15.2/CHANGELOG.md
---
 pkgs/by-name/fa/fast-resume/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast-resume/package.nix b/pkgs/by-name/fa/fast-resume/package.nix
index 843cf3081f69..eeede2765d9e 100644
--- a/pkgs/by-name/fa/fast-resume/package.nix
+++ b/pkgs/by-name/fa/fast-resume/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fast-resume";
-  version = "2.14.5";
+  version = "2.15.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angristan";
     repo = "fast-resume";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aBHsc6N/+SRmB4r8L6FD5ld6Q6pVpm1IjTq21C8Ch4U=";
+    hash = "sha256-gTpFuWg0dbcjdDfxbxp/GWvxiSgPHc4QuIPKBGdDXlU=";
   };
 
-  cargoHash = "sha256-3uxdr6vzcRIg4nL0dil1GBo0MCIzcD3rDSyQUuER/2w=";
+  cargoHash = "sha256-8essPA70vlocOxHJK0i9doojtfmyJ5R6TKP12nzZpoo=";
 
   nativeBuildInputs = [
     pkg-config
