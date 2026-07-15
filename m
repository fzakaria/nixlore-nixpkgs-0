From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgvector: 0.4.2 -> 0.5.0
Date: Wed, 15 Jul 2026 08:17:09 +0000
Message-ID: <542151.patch.c78a453825c2@nixpkgs.nixlore.dev>
In-Reply-To: <542151@nixpkgs.nixlore.dev>
References: <542151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542151/commits/c78a453825c201435b1b4901f8955de7ac14060d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgvector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index ea10cac552ce..d475a46d9a42 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "pgvector";
-  version = "0.4.2";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgvector";
     repo = "pgvector-python";
     tag = "v${version}";
-    hash = "sha256-jzUZK3zQxqajVqGbaQzLPzvK/k3Wck9jX95kkBH2IlY=";
+    hash = "sha256-hhI1dD/T/7m0zkH3ZoAsVbPyiZ8sQqilA05rV3Z5/t0=";
   };
 
   build-system = [ setuptools ];
