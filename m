From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.grpcio: remove outdated patch
Date: Tue, 10 Nov 2026 20:30:00 +0000
Message-ID: <586373.patch.12f02b84c60b@nixpkgs.nixlore.dev>
In-Reply-To: <586373@nixpkgs.nixlore.dev>
References: <586373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586373/commits/12f02b84c60b2b7e355fabf38e1aa533b5fedf82
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index e5c7bba6a861..e4355f54626b 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -28,11 +28,6 @@ buildPythonPackage rec {
     hash = "sha256-X1MCh9XeX39mCJ6tgd5E9nhxYpRNqzki76Zd/f8Qih0=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail cython==3.1.1 cython
-  '';
-
   outputs = [
     "out"
     "dev"
