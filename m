From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.spsdk-pyocd: relax pyocd dependency
Date: Tue, 26 Aug 2025 20:40:21 +0000
Message-ID: <437263.patch.fa927b3abc3c@nixpkgs.nixlore.dev>
In-Reply-To: <437263@nixpkgs.nixlore.dev>
References: <437263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437263/commits/fa927b3abc3c172b8750620674f4c59224b03015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk-pyocd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
index bd10411161e5..ef16cf229f66 100644
--- a/pkgs/development/python-modules/spsdk-pyocd/default.nix
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "pyocd"
+  ];
+
   dependencies = [
     pyocd
   ];
