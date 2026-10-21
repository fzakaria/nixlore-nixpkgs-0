From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.indexed-zstd: 1.7.1 -> 1.7.2
Date: Wed, 21 Oct 2026 16:48:24 +0000
Message-ID: <576920.patch.35221b367533@nixpkgs.nixlore.dev>
In-Reply-To: <576920@nixpkgs.nixlore.dev>
References: <576920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576920/commits/35221b36753381af97b90cccbc58389c6582799b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/indexed-zstd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
index 896237f98d75..8ef3702e0169 100644
--- a/pkgs/development/python-modules/indexed-zstd/default.nix
+++ b/pkgs/development/python-modules/indexed-zstd/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "indexed_zstd";
-  version = "1.7.1";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DspqT15rkF6qGs09l7Gt40B4qClIOkODn1zy7+lxUPQ=";
+    hash = "sha256-NquKQwJqPDWU4NlnhplMP5tMBAOdlS3y+twf1Upll7A=";
   };
 
   nativeBuildInputs = [
