From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] python3Packages.pycrc: update src.pname and homepage
Date: Sun, 14 Dec 2025 16:01:11 +0000
Message-ID: <470777.patch.3d87832e41cf@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/3d87832e41cf2827603a6dd23bc388ef89f2a62c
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
