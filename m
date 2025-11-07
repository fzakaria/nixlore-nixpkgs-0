From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doitlive: 5.1.0 -> 5.2.0
Date: Fri, 07 Nov 2025 21:37:56 +0000
Message-ID: <459578.patch.f8d11fe9c2e1@nixpkgs.nixlore.dev>
In-Reply-To: <459578@nixpkgs.nixlore.dev>
References: <459578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459578/commits/f8d11fe9c2e15b9e45abe98afbfad2e4e7fb5101
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doitlive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index 135609b55139..8ee85c2d2137 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "doitlive";
-  version = "5.1.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-trzSX58De36W401oVJMGrbPoyD9uksUewrIlq8BbJcU=";
+    hash = "sha256-BBu98ZfDaypJfE0KadrFOnd6d1ZLV6wC1Hd9YFjRcPo=";
   };
 
   build-system = with python3Packages; [ flit-core ];
