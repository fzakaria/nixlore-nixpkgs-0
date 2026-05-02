From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyintesishome: 1.8.5 -> 1.8.7
Date: Sat, 02 May 2026 16:36:07 +0000
Message-ID: <515905.patch.f7fe61fc34d9@nixpkgs.nixlore.dev>
In-Reply-To: <515905@nixpkgs.nixlore.dev>
References: <515905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515905/commits/f7fe61fc34d95a714c4878e6f18858c032bba9dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyintesishome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyintesishome/default.nix b/pkgs/development/python-modules/pyintesishome/default.nix
index 218cf2870c53..96ef3a1f9c93 100644
--- a/pkgs/development/python-modules/pyintesishome/default.nix
+++ b/pkgs/development/python-modules/pyintesishome/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pyintesishome";
-  version = "1.8.5";
+  version = "1.8.7";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jnimmo";
     repo = "pyIntesisHome";
     tag = version;
-    hash = "sha256-QgIvIn8I5EtJSNj1FdOI+DPgG7/y2ToQ62dhk7flieo=";
+    hash = "sha256-TwZAuu/mnChZwhZ5uGPiQ23curCiqTKWNgDrvwpgojc=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
