From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sciline: 26.9.0 -> 26.11.0
Date: Mon, 23 Nov 2026 09:37:33 +0000
Message-ID: <592041.patch.e0dbd18e2614@nixpkgs.nixlore.dev>
In-Reply-To: <592041@nixpkgs.nixlore.dev>
References: <592041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592041/commits/e0dbd18e261442ec0e2014b70361562f2f91142a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sciline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sciline/default.nix b/pkgs/development/python-modules/sciline/default.nix
index 20f9c44d9536..d5b70172679d 100644
--- a/pkgs/development/python-modules/sciline/default.nix
+++ b/pkgs/development/python-modules/sciline/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sciline";
-  version = "26.9.0";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "sciline";
     tag = finalAttrs.version;
-    hash = "sha256-jXMe1MVPxur5c79MIZB8gyKM471GVyuiCFsxOWB1qzo=";
+    hash = "sha256-Y65e1e53dao7UwxmP42WSEcsLtGV8YV8ueEKsE7IjfE=";
   };
 
   build-system = [
