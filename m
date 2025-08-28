From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.rowan: 1.3.0 -> 1.3.2
Date: Thu, 28 Aug 2025 03:29:37 +0000
Message-ID: <437765.patch.23e62a705d3b@nixpkgs.nixlore.dev>
In-Reply-To: <437765@nixpkgs.nixlore.dev>
References: <437765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437765/commits/23e62a705d3b8d2ad28cb93f3f90ca91d9785b6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rowan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rowan/default.nix b/pkgs/development/python-modules/rowan/default.nix
index 84b872d871a7..003582e9ea8b 100644
--- a/pkgs/development/python-modules/rowan/default.nix
+++ b/pkgs/development/python-modules/rowan/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "rowan";
-  version = "1.3.0";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glotzerlab";
     repo = "rowan";
     rev = "v${version}";
-    hash = "sha256-klIqyX04w1xYmYtAbLF5jwpcJ83oKOaENboxyCL70EY=";
+    hash = "sha256-fcxVpzLhbLjPIifNBx0olq1dUTmNM9IH38MQybkWZSg=";
   };
 
   nativeBuildInputs = [
