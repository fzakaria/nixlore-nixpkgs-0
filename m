From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python3Packages.pycrc: update src.pname and homepage
Date: Mon, 15 Dec 2025 23:15:34 +0000
Message-ID: <471180.patch.68ee3ce91203@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/68ee3ce91203906abd2cfd699d2374fe778a230f
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycrc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycrc/default.nix b/pkgs/development/python-modules/pycrc/default.nix
index 4cf0bda714aa..d466cd4b670d 100644
--- a/pkgs/development/python-modules/pycrc/default.nix
+++ b/pkgs/development/python-modules/pycrc/default.nix
@@ -10,13 +10,13 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchPypi {
-    pname = "PyCRC";
+    pname = "pythoncrc";
     inherit version;
-    sha256 = "d3b0e788b501f48ae2ff6eeb34652343c9095e4356a65df217ed29b51e4045b6";
+    hash = "sha256-qqSVNyKM56ATP8YX54AxLX6x4fT4LPRDZbatJw0kTaM=";
   };
 
   meta = {
-    homepage = "https://github.com/cristianav/PyCRC";
+    homepage = "https://pypi.org/project/pythoncrc";
     description = "Python libraries for CRC calculations (it supports CRC-16, CRC-32, CRC-CCITT, etc)";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ guibou ];
