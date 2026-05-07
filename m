From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyvista: 0.48.0 -> 0.48.1
Date: Thu, 07 May 2026 23:57:56 +0000
Message-ID: <517858.patch.d775b7ea4e92@nixpkgs.nixlore.dev>
In-Reply-To: <517858@nixpkgs.nixlore.dev>
References: <517858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517858/commits/d775b7ea4e921faf663b040af187c3867a97feb1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyvista/pyvista/compare/v0.48.0...v0.48.1
---
 pkgs/development/python-modules/pyvista/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvista/default.nix b/pkgs/development/python-modules/pyvista/default.nix
index c62e703846a0..69a19a84e60a 100644
--- a/pkgs/development/python-modules/pyvista/default.nix
+++ b/pkgs/development/python-modules/pyvista/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyvista";
-  version = "0.48.0";
+  version = "0.48.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyvista";
     repo = "pyvista";
     tag = "v${version}";
-    hash = "sha256-mdqngUVcZFB15FdzkVv38X4gz46hyORuJda2k0Dw30w=";
+    hash = "sha256-+pwMaWT/aQUijT91ODZUqhw+5xKdItL1BIU9XTpF56g=";
   };
 
   build-system = [ setuptools ];
