From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.handy-archives: 0.2.0 -> 0.3.0
Date: Tue, 01 Sep 2026 09:49:58 +0000
Message-ID: <558740.patch.90fd7d8ed705@nixpkgs.nixlore.dev>
In-Reply-To: <558740@nixpkgs.nixlore.dev>
References: <558740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558740/commits/90fd7d8ed705787646514b1f13e04bdfff0c8f71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/handy-archives/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/handy-archives/default.nix b/pkgs/development/python-modules/handy-archives/default.nix
index 743c25185d46..defb2ffb46d4 100644
--- a/pkgs/development/python-modules/handy-archives/default.nix
+++ b/pkgs/development/python-modules/handy-archives/default.nix
@@ -6,13 +6,13 @@
 }:
 buildPythonPackage rec {
   pname = "handy-archives";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "handy_archives";
-    hash = "sha256-+6IRAf2eKdXjtygjJhqq4GuTUGhvDSBneG1k3Oc+s/Y=";
+    hash = "sha256-Ko0SXNnEJDO5eDhINPSh3xhKnjuraL9EDfGEttrhL/M=";
   };
 
   build-system = [ flit-core ];
