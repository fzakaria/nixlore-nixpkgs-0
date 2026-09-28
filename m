From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xr-hardware: 1.1.1 -> 1.1.2
Date: Mon, 28 Sep 2026 17:54:03 +0000
Message-ID: <567964.patch.c9e07f8084a1@nixpkgs.nixlore.dev>
In-Reply-To: <567964@nixpkgs.nixlore.dev>
References: <567964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567964/commits/c9e07f8084a1ab88f6be5284cf0fb29b9960c551
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/monado/utilities/xr-hardware/-/releases/1.1.2

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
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
