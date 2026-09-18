From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-output: 0.2.14 -> 0.2.15
Date: Fri, 18 Sep 2026 10:26:28 +0000
Message-ID: <564539.patch.12700ca9ac2e@nixpkgs.nixlore.dev>
In-Reply-To: <564539@nixpkgs.nixlore.dev>
References: <564539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564539/commits/12700ca9ac2e6b88d7e0df06aaac7aca90950353
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon-output/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-output/default.nix b/pkgs/development/python-modules/colcon-output/default.nix
index 7fb17299e7aa..385f514b6736 100644
--- a/pkgs/development/python-modules/colcon-output/default.nix
+++ b/pkgs/development/python-modules/colcon-output/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "colcon-output";
-  version = "0.2.14";
+  version = "0.2.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-output";
     tag = version;
-    hash = "sha256-Zt8ZG2SZAgS1iXMnu3b2dSoP9IzrwLwMUXVSJWqRV9w=";
+    hash = "sha256-kRMe4cg7ZUHAHdbyopJK61XQn7mPKpmbHj+qisrGO1E=";
   };
 
   build-system = [ setuptools ];
