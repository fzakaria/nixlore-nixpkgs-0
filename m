From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.grpcio-tools: remove outdated patch
Date: Tue, 10 Nov 2026 20:30:01 +0000
Message-ID: <586373.patch.4c5281dfc449@nixpkgs.nixlore.dev>
In-Reply-To: <586373@nixpkgs.nixlore.dev>
References: <586373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586373/commits/4c5281dfc4491f2acfce1efc5115c6b629f7645f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-tools/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index 6358cde5c274..6d49dbc03413 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -22,11 +22,6 @@ buildPythonPackage rec {
     hash = "sha256-1vHuIToH3pRiyQ7l3r5KeN/yAwag+zlKZdSLL5T+MaE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython==3.1.1" Cython
-  '';
-
   outputs = [
     "out"
     "dev"
