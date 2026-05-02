From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: "format = "other";" -> "pyproject = false;"
Date: Sat, 02 May 2026 22:25:39 +0000
Message-ID: <515980.patch.e1812ab0c62b@nixpkgs.nixlore.dev>
In-Reply-To: <515980@nixpkgs.nixlore.dev>
References: <515980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515980/commits/e1812ab0c62beccedcdf95fb513a64a3a114d3ba
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neuron/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neuron/package.nix b/pkgs/by-name/ne/neuron/package.nix
index 9b3d54ccbe30..9a721411cecb 100644
--- a/pkgs/by-name/ne/neuron/package.nix
+++ b/pkgs/by-name/ne/neuron/package.nix
@@ -28,8 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "neuron";
   version = "8.2.7";
 
-  # format is for pythonModule conversion
-  format = "other";
+  # pyproject is for pythonModule conversion
+  pyproject = false;
 
   nativeBuildInputs = [
     cmake
