From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colanderalchemy: fix incorrect pname
Date: Mon, 22 Dec 2025 15:20:59 +0000
Message-ID: <473320.patch.5f0d20b95f3f@nixpkgs.nixlore.dev>
In-Reply-To: <473320@nixpkgs.nixlore.dev>
References: <473320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473320/commits/5f0d20b95f3f07a2c866575eed5077b070f98b76
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colanderalchemy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
index 089c1c506927..78dfa0330163 100644
--- a/pkgs/development/python-modules/colanderalchemy/default.nix
+++ b/pkgs/development/python-modules/colanderalchemy/default.nix
@@ -7,12 +7,13 @@
 }:
 
 buildPythonPackage rec {
-  pname = "colanderclchemy";
+  pname = "colanderalchemy";
   version = "0.3.4";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
+    inherit version;
+    pname = "ColanderAlchemy";
     sha256 = "006wcfch2skwvma9bq3l06dyjnz309pa75h1rviq7i4pd9g463bl";
   };
 
