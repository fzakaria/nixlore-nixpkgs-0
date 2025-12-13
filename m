From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] touying: 0.13.2 -> 0.14.4
Date: Sat, 13 Dec 2025 20:24:00 +0000
Message-ID: <470539.patch.77fe8f6b2cb9@nixpkgs.nixlore.dev>
In-Reply-To: <470539@nixpkgs.nixlore.dev>
References: <470539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470539/commits/77fe8f6b2cb9ce8bfa1bd207692d3d00583dd4f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/touying/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/touying/default.nix b/pkgs/development/python-modules/touying/default.nix
index 95b88db5dd8d..1d982dda4c06 100644
--- a/pkgs/development/python-modules/touying/default.nix
+++ b/pkgs/development/python-modules/touying/default.nix
@@ -15,23 +15,20 @@
 
 buildPythonPackage rec {
   pname = "touying";
-  version = "0.13.2";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "touying-typ";
     repo = "touying-exporter";
     tag = version;
-    hash = "sha256-gcr3KS2Qm8CMA+8AeC0hbGi9Gjj5sMr6gJkuoZWUEGY=";
+    hash = "sha256-3e5LWI3ysklTj9WY0PF4+7spEARZYel/aS1R+elfMp0=";
   };
 
   build-system = [
     setuptools
   ];
 
-  pythonRemoveDeps = [
-    "argparse"
-  ];
   dependencies = [
     jinja2
     pillow
