From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xarray: fix src hash
Date: Mon, 15 Dec 2025 17:13:40 +0000
Message-ID: <471078.patch.9db703830331@nixpkgs.nixlore.dev>
In-Reply-To: <471078@nixpkgs.nixlore.dev>
References: <471078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471078/commits/9db703830331c6b71dd5cde909180abcb8285996
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like GitHub has updated the archive, and the old one is not on
cache.nixos.org, so users cannot get it.
---
 pkgs/development/python-modules/xarray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index c437b89e54b0..3eb8f37d3bca 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     owner = "pydata";
     repo = "xarray";
     tag = "v${version}";
-    hash = "sha256-Yk1nZkCsb54Rynlr4x1BEjT4ldZXUA96w31MzULB+Yo=";
+    hash = "sha256-s69BMjglj8mSW4N1QlT6go4o7MEjk6Xs9s6wAc8hCBA=";
   };
 
   postPatch = ''
