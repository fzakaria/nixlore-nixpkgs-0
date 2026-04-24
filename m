From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiortc: relax av constraint
Date: Fri, 24 Apr 2026 22:02:27 +0000
Message-ID: <513194.patch.81ca1b9f12c6@nixpkgs.nixlore.dev>
In-Reply-To: <513194@nixpkgs.nixlore.dev>
References: <513194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513194/commits/81ca1b9f12c619b7aa063faab71db15e0c191ee2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiortc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
index c1111963e9f0..12710d9f4eaf 100644
--- a/pkgs/development/python-modules/aiortc/default.nix
+++ b/pkgs/development/python-modules/aiortc/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage rec {
     dnspython
   ];
 
+  pythonRelaxDeps = [ "av" ];
+
   nativeCheckInputs = [
     numpy
     pytestCheckHook
