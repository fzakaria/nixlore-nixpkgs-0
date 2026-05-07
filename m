From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyvista: 0.48.1 -> 0.48.2
Date: Thu, 07 May 2026 23:57:57 +0000
Message-ID: <517858.patch.f9696ee5cb76@nixpkgs.nixlore.dev>
In-Reply-To: <517858@nixpkgs.nixlore.dev>
References: <517858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517858/commits/f9696ee5cb76ee7ce9c6a4b78724563acbd2cb3f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyvista/pyvista/compare/v0.48.1…v0.48.2
---
 pkgs/development/python-modules/pyvista/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvista/default.nix b/pkgs/development/python-modules/pyvista/default.nix
index 69a19a84e60a..361e70c452f2 100644
--- a/pkgs/development/python-modules/pyvista/default.nix
+++ b/pkgs/development/python-modules/pyvista/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyvista";
-  version = "0.48.1";
+  version = "0.48.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyvista";
     repo = "pyvista";
     tag = "v${version}";
-    hash = "sha256-+pwMaWT/aQUijT91ODZUqhw+5xKdItL1BIU9XTpF56g=";
+    hash = "sha256-tXTDZ1htOGTrdiqbCyMiCQz44lHN5ruqW6bWkc3G2CI=";
   };
 
   build-system = [ setuptools ];
