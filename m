From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.xdg: remove unused clikit input
Date: Sat, 08 Aug 2026 16:28:38 +0000
Message-ID: <550529.patch.472f1245e305@nixpkgs.nixlore.dev>
In-Reply-To: <550529@nixpkgs.nixlore.dev>
References: <550529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550529/commits/472f1245e305810ef48eb1cf5f0114ac3cd8f561
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xdg/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/xdg/default.nix b/pkgs/development/python-modules/xdg/default.nix
index 03ef70b40367..75a13334dd93 100644
--- a/pkgs/development/python-modules/xdg/default.nix
+++ b/pkgs/development/python-modules/xdg/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  clikit,
   poetry-core,
 }:
 
@@ -21,8 +20,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ poetry-core ];
 
-  propagatedBuildInputs = [ clikit ];
-
   # sdist has no tests
   doCheck = false;
 
