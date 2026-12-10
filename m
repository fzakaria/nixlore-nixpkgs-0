From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: 0.10.0 -> 0.10.1
Date: Thu, 10 Dec 2026 20:07:14 +0000
Message-ID: <600478.patch.530db630fbd7@nixpkgs.nixlore.dev>
In-Reply-To: <600478@nixpkgs.nixlore.dev>
References: <600478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600478/commits/530db630fbd72e99272607d464f2d649784c9a19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bc75ee991493e981cc589f7135d77ac6d43e098)
---
 pkgs/by-name/ob/obfs4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index 4e3d42d77703..459661017676 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "obfs4";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     # will collide with lyrebird Gtk3 program.
     repo = "lyrebird";
     tag = finalAttrs.version;
-    hash = "sha256-E8rGC2vAc40tkKxa2+sgFcuEFGkhDpnXNkqFwDpy3Mw=";
+    hash = "sha256-7nk904it7H+jFe3xdFnV7vGCCY79Z2dE5UMtiBLUWYI=";
   };
 
-  vendorHash = "sha256-deeA38W+0ffSy4mtRRe+NtirCaLGHfOVjkFH5YTmzus=";
+  vendorHash = "sha256-6psAXTrp1k8Su32VP9xuvE62fc8VlkFHM3JB8lRCNf0=";
 
   ldflags = [
     "-s"
