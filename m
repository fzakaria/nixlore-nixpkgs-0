From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cogapp: 3.5.1 -> 3.6.0
Date: Sun, 21 Sep 2025 19:11:39 +0000
Message-ID: <445030.patch.9d54246bf7da@nixpkgs.nixlore.dev>
In-Reply-To: <445030@nixpkgs.nixlore.dev>
References: <445030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445030/commits/9d54246bf7dad2129beb0add68295bfb530b8e23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cogapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cogapp/default.nix b/pkgs/development/python-modules/cogapp/default.nix
index 76b48aec073f..bd737273ca99 100644
--- a/pkgs/development/python-modules/cogapp/default.nix
+++ b/pkgs/development/python-modules/cogapp/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "cogapp";
-  version = "3.5.1";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nedbat";
     repo = "cog";
     tag = "v${version}";
-    hash = "sha256-tUFqvG1SzoMc/cWAIOpNaf161KbRqscjNnxThg9slu8=";
+    hash = "sha256-46ojLTu1elNcjmWSKJuGKDG4XETLLnJDIpL2Al6/aX0=";
   };
 
   build-system = [ setuptools ];
