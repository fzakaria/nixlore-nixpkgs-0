From: "Chris Marchesi" <chrism@vancluevertech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-wayland2: 1.0.1 -> 1.0.2
Date: Fri, 04 Sep 2026 16:55:40 +0000
Message-ID: <559958.patch.b51022332fe0@nixpkgs.nixlore.dev>
In-Reply-To: <559958@nixpkgs.nixlore.dev>
References: <559958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559958/commits/b51022332fe01f0da5fb1a5d51f4272bfcef1c10
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
    https://github.com/NVIDIA/egl-wayland2/releases/tag/v1.0.2
---
 pkgs/by-name/eg/egl-wayland2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/egl-wayland2/package.nix b/pkgs/by-name/eg/egl-wayland2/package.nix
index 5af0b014e10a..8dd9d5c94b4c 100644
--- a/pkgs/by-name/eg/egl-wayland2/package.nix
+++ b/pkgs/by-name/eg/egl-wayland2/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-wayland2";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-wayland2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Udr+tihx/Si2ynFyM1FW2CIUgTg9SQn7AgrOPpGTxpY=";
+    hash = "sha256-oL5qXRmPqOASfEQN7eEltDj4+R2JxczDrKWWkY29amQ=";
   };
 
   depsBuildBuild = [
