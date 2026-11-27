From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: 1.30.5 -> 1.30.7
Date: Fri, 27 Nov 2026 02:11:09 +0000
Message-ID: <593941.patch.df6f4bbcfd5c@nixpkgs.nixlore.dev>
In-Reply-To: <593941@nixpkgs.nixlore.dev>
References: <593941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593941/commits/df6f4bbcfd5c1d9392aebe79bc6ba2e0281bec32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11fd05a96145aca25f98effd5b7abe36a6e241cd)
---
 pkgs/by-name/po/podman-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 5a98ec408c26..e33ec97bab97 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -28,7 +28,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "podman-desktop";
-  version = "1.30.5";
+  version = "1.30.7";
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script { extraArgs = [ "--use-github-releases" ]; })
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "podman-desktop";
     repo = "podman-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iQe3HU31iEDwbZbnhQypvvqiGXnF4yFG+4NWlVZVlkE=";
+    hash = "sha256-c23V64fzC4/JKYlBVrECUzj/qcG7wqKctwZq9zhp6E4=";
   };
 
   pnpmDeps = fetchPnpmDeps {
