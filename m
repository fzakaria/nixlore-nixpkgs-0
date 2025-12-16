From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/50] python3Packages.cma: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:19:46 +0000
Message-ID: <471221.patch.66e3813c003d@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/66e3813c003d8cb2808bca178cfb6678d4e4b291
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
index 829d15efad6b..a931ae4b5384 100644
--- a/pkgs/development/python-modules/cma/default.nix
+++ b/pkgs/development/python-modules/cma/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "CMA-ES";
     repo = "pycma";
     tag = "r${version}";
-    hash = "sha256-2uCn5CZma9RLK8zaaPhiQCqnK+2dWgLNr5+Ck2cV6vI=";
+    hash = "sha256-ArdgaeeSjl6PcfkdJy+TNRBzwHuWlBUuOcDDJvHEgno=";
   };
 
   # setuptools.errors.PackageDiscoveryError:
