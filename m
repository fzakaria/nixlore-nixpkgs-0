From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.preshed: 3.0.15 -> 3.0.16
Date: Mon, 07 Dec 2026 16:18:33 +0000
Message-ID: <598813.patch.d8b8ce973f5f@nixpkgs.nixlore.dev>
In-Reply-To: <598813@nixpkgs.nixlore.dev>
References: <598813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598813/commits/d8b8ce973f5f9ecdcab91315b3bd8fa3682c2cfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/preshed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
index 0d51c8b30ae3..72d461a28787 100644
--- a/pkgs/development/python-modules/preshed/default.nix
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "preshed";
-  version = "3.0.15";
+  version = "3.0.16";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-R8bM2eK1Y59Zg6FkW7Jw6IEpZMA/I+mJ7nmWxkaR/cg=";
+    hash = "sha256-VLEG6FCkDdHiqbA/GR4dxxmNza/KzcCPvCxwjbatFP0=";
   };
 
   nativeBuildInputs = [ cython_3_2 ];
