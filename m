From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.tornado:_6.5.7_=E2=86=92_6.5.10?=
Date: Wed, 16 Sep 2026 15:30:22 +0000
Message-ID: <563949.patch.e237dbded44c@nixpkgs.nixlore.dev>
In-Reply-To: <563949@nixpkgs.nixlore.dev>
References: <563949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563949/commits/e237dbded44cacde1698b73217b34c2424e8892d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 2cd462786b20..db9470af3c9c 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tornado";
-  version = "6.5.7";
+  version = "6.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tornadoweb";
     repo = "tornado";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iE0Tf95zmPoZJhw7FDLzTmv8HaWds3ZU5xzZSMvxFH4=";
+    hash = "sha256-6OF9XuveS7pTYYE2vHkMgQweC7DDa5I5p2DaKNXGvw4=";
   };
 
   build-system = [ setuptools ];
