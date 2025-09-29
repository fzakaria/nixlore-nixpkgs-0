From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] friture: 0.51 -> 0.54
Date: Mon, 29 Sep 2025 19:10:23 +0000
Message-ID: <447274.patch.58949b9cb840@nixpkgs.nixlore.dev>
In-Reply-To: <447274@nixpkgs.nixlore.dev>
References: <447274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447274/commits/58949b9cb84084fdf487c6637b35db980c5ab5b1
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/friture/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/friture/package.nix b/pkgs/by-name/fr/friture/package.nix
index 127e163f4735..c3900ab28336 100644
--- a/pkgs/by-name/fr/friture/package.nix
+++ b/pkgs/by-name/fr/friture/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "friture";
-  version = "0.51";
+  version = "0.54";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tlecomte";
     repo = "friture";
     rev = "v${version}";
-    hash = "sha256-1Swkk7bhQTSo17Gj0i1VNiIt+fSXgDIeWfJ9LpoUEHg=";
+    hash = "sha256-KWj2AhPloomjYwd7besX5QIG8snZe1L2hATEfm/HaIE=";
   };
 
   postPatch = ''
@@ -34,6 +34,8 @@ python3Packages.buildPythonApplication rec {
   buildInputs = with qt5; [ qtquickcontrols2 ];
 
   propagatedBuildInputs = with python3Packages; [
+    platformdirs
+    pyinstaller
     sounddevice
     pyopengl
     pyopengl-accelerate
