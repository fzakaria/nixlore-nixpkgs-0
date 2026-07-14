From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.python-can: relax wrapt constraint
Date: Tue, 14 Jul 2026 15:38:53 +0000
Message-ID: <541843.patch.087259bf03fb@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/087259bf03fb9e18cf13e08d9a73c7465784f0d7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-can/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-can/default.nix b/pkgs/development/python-modules/python-can/default.nix
index 2d862212805b..210f66365d91 100644
--- a/pkgs/development/python-modules/python-can/default.nix
+++ b/pkgs/development/python-modules/python-can/default.nix
@@ -42,6 +42,8 @@ buildPythonPackage rec {
     wrapt
   ];
 
+  pythonRelaxDeps = [ "wrapt" ];
+
   optional-dependencies = {
     serial = [ pyserial ];
     seeedstudio = [ pyserial ];
