From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pgvector: 0.5.0 -> 0.5.1
Date: Sun, 11 Oct 2026 03:37:13 +0000
Message-ID: <572679.patch.495bfb5107d1@nixpkgs.nixlore.dev>
In-Reply-To: <572679@nixpkgs.nixlore.dev>
References: <572679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572679/commits/495bfb5107d19f9f130fb70d1a14810d3e2f0029
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgvector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index d475a46d9a42..502ea8ae81fa 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "pgvector";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgvector";
     repo = "pgvector-python";
     tag = "v${version}";
-    hash = "sha256-hhI1dD/T/7m0zkH3ZoAsVbPyiZ8sQqilA05rV3Z5/t0=";
+    hash = "sha256-PseAIFks2f3VPn0oag599tI+cyQOdO3HlmTSNDXfoX4=";
   };
 
   build-system = [ setuptools ];
