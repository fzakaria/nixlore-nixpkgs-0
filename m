From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xr-hardware: 1.1.1 -> 1.1.2
Date: Fri, 02 Oct 2026 20:20:22 +0000
Message-ID: <569569.patch.4d41e2aacaa3@nixpkgs.nixlore.dev>
In-Reply-To: <569569@nixpkgs.nixlore.dev>
References: <569569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569569/commits/4d41e2aacaa39704c3dba282e3d0ed248f861f5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/monado/utilities/xr-hardware/-/releases/1.1.2

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit c9e07f8084a1ab88f6be5284cf0fb29b9960c551)
---
 pkgs/by-name/xr/xr-hardware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xr-hardware/package.nix b/pkgs/by-name/xr/xr-hardware/package.nix
index 2f85fc3bc39a..9c60f1eee696 100644
--- a/pkgs/by-name/xr/xr-hardware/package.nix
+++ b/pkgs/by-name/xr/xr-hardware/package.nix
@@ -7,14 +7,14 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xr-hardware";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado/utilities";
     repo = "xr-hardware";
     tag = finalAttrs.version;
-    hash = "sha256-w35/LoozCJz0ytHEHWsEdCaYYwyGU6sE13iMckVdOzY=";
+    hash = "sha256-stJjjencaO7cDOyVak2BaDnPQsjsX63+9dwY0Q//7To=";
   };
 
   nativeBuildInputs = [
