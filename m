From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangolin-cli: 0.16.0 -> 0.17.0
Date: Fri, 18 Sep 2026 18:33:45 +0000
Message-ID: <564680.patch.fc877ef9a4c8@nixpkgs.nixlore.dev>
In-Reply-To: <564680@nixpkgs.nixlore.dev>
References: <564680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564680/commits/fc877ef9a4c87de9a354b5d751e23f0ec3d62b33
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fosrl/cli/compare/0.16.0...0.17.0

Changelog: https://github.com/fosrl/cli/releases/tag/0.17.0
---
 pkgs/by-name/pa/pangolin-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
index c27cdb3be96b..0ad6a5a0ce8a 100644
--- a/pkgs/by-name/pa/pangolin-cli/package.nix
+++ b/pkgs/by-name/pa/pangolin-cli/package.nix
@@ -10,20 +10,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "pangolin-cli";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-lde0hkXJVZnv8rQrqy/FNNw96iMjMvzwAdZHl/vruMA=";
+    hash = "sha256-zmPe+dxbwdKAY+6xTQV7CwIifRMOjKSFwJU8IjytgXQ=";
   };
 
   ldflags = [
-    "-X github.com/fosrl/cli/internal/version.Version=${finalAttrs.version}"
+    "-X=github.com/fosrl/cli/internal/version.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-Qp0fSkbjxGTo2FHq31oCH2JD13aCZdMwf/rS4lDygio=";
+  vendorHash = "sha256-BAI5T7W0Wixcn11sr41cIMYlfsnjNAcuzYnDLWI1pcs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
