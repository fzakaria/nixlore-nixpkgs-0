From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: 2.3.5 -> 2.3.6
Date: Mon, 30 Nov 2026 16:53:56 +0000
Message-ID: <595664.patch.67e68ec9d4b1@nixpkgs.nixlore.dev>
In-Reply-To: <595664@nixpkgs.nixlore.dev>
References: <595664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595664/commits/67e68ec9d4b1972939b354cf5aaca5a99cf7f678
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miniflux/v2/compare/2.3.5...2.3.6

Changelog: https://miniflux.app/releases/2.3.6.html
(cherry picked from commit e3d558564d80b39dddafbf878039c65bc0439085)
---
 pkgs/by-name/mi/miniflux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 12ed9213ae46..1de1340ec2ed 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "miniflux";
-  version = "2.3.5";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "v2";
     tag = finalAttrs.version;
-    hash = "sha256-qia5Xnmku0w6o2UVfxKvAHicF/1pAKcXIfQf8A/wmVM=";
+    hash = "sha256-bNy2ARqMTWJBjbEm/8ioJ0EQHPN8UKbWChP3VU/ETO0=";
   };
 
-  vendorHash = "sha256-st4lJ12JwHv1AwxNEEzus+8GkDn5C3bmBJjJtzVt1v0=";
+  vendorHash = "sha256-LaDqhRy/f9psuOXSLvl0kFOAiaBsIMBoNZsNUKDvYBw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
