From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.molecule-plugins: 25.8.12 -> 26.11.0
Date: Thu, 09 Jul 2026 14:15:09 +0000
Message-ID: <540003.patch.1c1459de6f75@nixpkgs.nixlore.dev>
In-Reply-To: <540003@nixpkgs.nixlore.dev>
References: <540003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540003/commits/1c1459de6f7505807a4270e5edd5a4d73351837c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/plugins.nix b/pkgs/development/python-modules/molecule/plugins.nix
index 6716c01a6091..5146459d42b0 100644
--- a/pkgs/development/python-modules/molecule/plugins.nix
+++ b/pkgs/development/python-modules/molecule/plugins.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "molecule-plugins";
-  version = "25.8.12";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ansible-community";
     repo = "molecule-plugins";
     tag = "v${version}";
-    hash = "sha256-wTvJ+cjZMTOyaqqDZsA1wsKCpu2FEi69IBlSTxNs3/M=";
+    hash = "sha256-VT1ga0Cd6A0vom1DB42iWYygj+FRS7OAptIGsYytKbY=";
   };
 
   # reverse the dependency
