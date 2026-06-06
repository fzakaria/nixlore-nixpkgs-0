From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyftdi: 0.57.1 -> 0.57.2
Date: Sat, 06 Jun 2026 20:24:35 +0000
Message-ID: <528932.patch.282744cc198f@nixpkgs.nixlore.dev>
In-Reply-To: <528932@nixpkgs.nixlore.dev>
References: <528932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528932/commits/282744cc198f59b5eb24ab6c7f231045e01e2c24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyftdi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyftdi/default.nix b/pkgs/development/python-modules/pyftdi/default.nix
index b7fd3ccd2308..e5959a92f80c 100644
--- a/pkgs/development/python-modules/pyftdi/default.nix
+++ b/pkgs/development/python-modules/pyftdi/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyftdi";
-  version = "0.57.1";
+  version = "0.57.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eblot";
     repo = "pyftdi";
     tag = "v${version}";
-    hash = "sha256-RkZXcGvCZXmFrLvj7YqHc6FeZskEqMSQcYgizBSuwIk=";
+    hash = "sha256-v6WcDwKVnLB2SwWiKG0VYg1VTyaSDz0QvG3hAQs7YHI=";
   };
 
   build-system = [ setuptools ];
