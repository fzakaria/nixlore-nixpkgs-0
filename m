From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overturemaps: 0.17.0 -> 0.18.0
Date: Wed, 10 Dec 2025 22:12:50 +0000
Message-ID: <469728.patch.384bb3d12ab7@nixpkgs.nixlore.dev>
In-Reply-To: <469728@nixpkgs.nixlore.dev>
References: <469728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469728/commits/384bb3d12ab79d92c9159b22c6224213a1d31776
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index ca635b3bd7d6..1ebab5ccd797 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "overturemaps";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-s8/yV3eneSsQgK8vJqhEBoidgLurz84XgS7qiuLWOEQ=";
+    hash = "sha256-D2WAeuwT0ujr30YiWlMuIM3oFohTrOBKdSlW6AL9BrA=";
   };
 
   build-system = with python3Packages; [ poetry-core ];
