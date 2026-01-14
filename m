From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] zerobin: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:41 +0000
Message-ID: <479981.patch.088fcedc4637@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/088fcedc46375e0b59c1da3f0cee459a862fccb3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerobin/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ze/zerobin/package.nix b/pkgs/by-name/ze/zerobin/package.nix
index ba73962d9833..1ff4b914e546 100644
--- a/pkgs/by-name/ze/zerobin/package.nix
+++ b/pkgs/by-name/ze/zerobin/package.nix
@@ -17,8 +17,6 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1dfy3h823ylz4w2vv3mrmnmiyvf6rvyvsp4j3llr074w9id0zy16";
   };
 
-  disabled = python3Packages.pythonOlder "3.7";
-
   nativeBuildInputs = [
     python3Packages.doit
     python3Packages.pyscss
