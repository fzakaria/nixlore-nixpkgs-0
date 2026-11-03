From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgsize: 4.0.2 -> 4.1.0
Date: Tue, 03 Nov 2026 22:41:04 +0000
Message-ID: <582858.patch.477e8a3eb8c1@nixpkgs.nixlore.dev>
In-Reply-To: <582858@nixpkgs.nixlore.dev>
References: <582858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582858/commits/477e8a3eb8c19c118065aa2277d3f63d57eae774
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imgsize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
index 92f6870f2f11..d3ccf212057c 100644
--- a/pkgs/development/python-modules/imgsize/default.nix
+++ b/pkgs/development/python-modules/imgsize/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage rec {
   pname = "imgsize";
-  version = "4.0.2";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ojii";
     repo = "imgsize";
     tag = version;
-    hash = "sha256-pHLYDC3UjrCKOdfgo2OreE5hGyIyWVSIsQR6piJZe6k=";
+    hash = "sha256-5EpmZMszpubl3/vyCufADLwNlrHN3JwnLlLzR4xN2fw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-AXBd6cCpBVEYnU/uqynnO8wsVypV34r023kwzwSsbe4=";
+    hash = "sha256-I62N8iW0CZ2UVzUSqCnOto1otmmRANa4SKszbHBk39w=";
   };
 
   nativeBuildInputs = [
