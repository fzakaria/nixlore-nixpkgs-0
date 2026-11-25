From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvista: 0.49.2 -> 0.49.3
Date: Wed, 25 Nov 2026 18:18:32 +0000
Message-ID: <593208.patch.cf769faaf67a@nixpkgs.nixlore.dev>
In-Reply-To: <593208@nixpkgs.nixlore.dev>
References: <593208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593208/commits/cf769faaf67a1fd22065a3ec8fbac9e45aff1fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvista/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvista/default.nix b/pkgs/development/python-modules/pyvista/default.nix
index f1b58fe955a0..faf207c883c2 100644
--- a/pkgs/development/python-modules/pyvista/default.nix
+++ b/pkgs/development/python-modules/pyvista/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pyvista";
-  version = "0.49.2";
+  version = "0.49.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyvista";
     repo = "pyvista";
     tag = "v${version}";
-    hash = "sha256-Ex+mKhqj1qM4x9r7wpmVMt2XxAiKtvyakIgxJJ8TrIU=";
+    hash = "sha256-wrCWIBHBmKtLFSE6hKIqusmSQTkvpBrY3OYknQaYgzA=";
   };
 
   build-system = [ setuptools ];
