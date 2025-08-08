From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.halohome: relax bleak constraint
Date: Fri, 08 Aug 2025 22:09:50 +0000
Message-ID: <432112.patch.eff63c140cb4@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112/commits/eff63c140cb4a6e4d2b81ac191d48ce1bd460947
X-GitHub-Login: s0ssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/halohome/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/halohome/default.nix b/pkgs/development/python-modules/halohome/default.nix
index 967b0b08a39f..b4d79a6a5a7e 100644
--- a/pkgs/development/python-modules/halohome/default.nix
+++ b/pkgs/development/python-modules/halohome/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     csrmesh
   ];
 
+  pythonRelaxDeps = [ "bleak" ];
+
   # Project has no tests
   doCheck = false;
 
