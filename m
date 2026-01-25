From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtawesome: 1.4.0 -> 1.4.1
Date: Sun, 25 Jan 2026 02:58:56 +0000
Message-ID: <483544.patch.7440b1b9d69b@nixpkgs.nixlore.dev>
In-Reply-To: <483544@nixpkgs.nixlore.dev>
References: <483544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483544/commits/7440b1b9d69bda3f293be2f1944e4e873d87e785
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtawesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtawesome/default.nix b/pkgs/development/python-modules/qtawesome/default.nix
index 9a4ce22f7a1e..0ebfd595ed30 100644
--- a/pkgs/development/python-modules/qtawesome/default.nix
+++ b/pkgs/development/python-modules/qtawesome/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "qtawesome";
-  version = "1.4.0";
+  version = "1.4.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "spyder-ide";
     repo = "qtawesome";
     tag = "v${version}";
-    hash = "sha256-VjUlP+5QU9ApD09UNvF48b0gepCUpVO6U6zYaKm0KoE=";
+    hash = "sha256-CdELoMML7j9m1HrAY8MhKcYx5Q4xuEMZIBeyzQnRQtk=";
   };
 
   propagatedBuildInputs = [
