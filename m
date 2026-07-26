From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patatt: 0.7.0 -> 0.8.0
Date: Sun, 26 Jul 2026 16:34:46 +0000
Message-ID: <546000.patch.65c6d9351bc4@nixpkgs.nixlore.dev>
In-Reply-To: <546000@nixpkgs.nixlore.dev>
References: <546000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546000/commits/65c6d9351bc4a83b319db436916c00de6a30915b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patatt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/patatt/package.nix b/pkgs/by-name/pa/patatt/package.nix
index 5e4fbbf55d72..3d5c89b3c29f 100644
--- a/pkgs/by-name/pa/patatt/package.nix
+++ b/pkgs/by-name/pa/patatt/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "patatt";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-97K+ihXyUfu8kMa3NKuRBlSnqdGENpzp53ttJuQ7nuo=";
+    hash = "sha256-wia15+RJpJgbgnxI4lhqko+kW2kK8Zo4krknmzNPJVE=";
   };
 
   build-system = with python3Packages; [
