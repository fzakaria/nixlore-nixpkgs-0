From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] python3Packages.llama-index-readers-s3: fix build by setting hatchling as build-system
Date: Mon, 25 Aug 2025 03:06:41 +0000
Message-ID: <436656.patch.b47ac1a348e4@nixpkgs.nixlore.dev>
In-Reply-To: <436656@nixpkgs.nixlore.dev>
References: <436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436656/commits/b47ac1a348e4297b026cfc4e9907456c4435af74
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-s3/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-s3/default.nix b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
index 9f40cadfdf5c..a5e7e59fb0c5 100644
--- a/pkgs/development/python-modules/llama-index-readers-s3/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   llama-index-core,
   llama-index-readers-file,
-  poetry-core,
+  hatchling,
   pythonOlder,
   s3fs,
 }:
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-3wzxfKkwhC4YfUYPBa/XKqIZQ6zLgB9SSHR+vPhwzOA=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     llama-index-core
