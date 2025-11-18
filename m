From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.uvicorn-worker: 0.3.0 -> 0.4.0
Date: Tue, 18 Nov 2025 01:10:23 +0000
Message-ID: <462746.patch.e8634318d011@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/e8634318d011ca9364c347796cc4914633080c36
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kludex/uvicorn-worker/releases/tag/0.4.0
---
 pkgs/development/python-modules/uvicorn-worker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uvicorn-worker/default.nix b/pkgs/development/python-modules/uvicorn-worker/default.nix
index 320dee57a853..28a680bc4ea3 100644
--- a/pkgs/development/python-modules/uvicorn-worker/default.nix
+++ b/pkgs/development/python-modules/uvicorn-worker/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "uvicorn-worker";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "uvicorn-worker";
     tag = version;
-    hash = "sha256-a5L4H1Bym5Dx9/pGL/Vz6ZO699t/1Wmc1ExIb0t/ISc=";
+    hash = "sha256-qfk3lkHwuGbRWj4D65EontmEgKtk7ILq6gZCrxcrrJU=";
   };
 
   build-system = [ hatchling ];
