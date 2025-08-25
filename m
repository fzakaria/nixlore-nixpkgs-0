From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] python3Packages.llama-index-vector-stores-google: fix build by setting hatchling as build-system
Date: Mon, 25 Aug 2025 03:06:45 +0000
Message-ID: <436656.patch.a55ad07ef1d9@nixpkgs.nixlore.dev>
In-Reply-To: <436656@nixpkgs.nixlore.dev>
References: <436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436656/commits/a55ad07ef1d92ce203e8757b5bee54914cabd67a
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-google/default.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix
index 7449e0113e1a..38e63021e9ae 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   google-generativeai,
   llama-index-core,
-  poetry-core,
+  hatchling,
   pythonOlder,
 }:
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "google-generativeai" ];
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   dependencies = [
