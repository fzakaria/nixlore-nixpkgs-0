From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 38.5.1 -> 38.5.5
Date: Wed, 13 May 2026 16:03:28 +0000
Message-ID: <519835.patch.6035e0565a53@nixpkgs.nixlore.dev>
In-Reply-To: <519835@nixpkgs.nixlore.dev>
References: <519835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519835/commits/6035e0565a53f3f874a0fe1fb6d0c99495e2b7c3
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/rucio/rucio/compare/38.5.1...38.5.5
---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index d5e0f6aecae9..9161aed2dc8d 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -40,13 +40,13 @@
 }:
 
 let
-  version = "38.5.1";
+  version = "38.5.5";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-MJcWTUg072EmG5j4fFTCuWI0ABqITLSINwp2nxVnj4A=";
+    hash = "sha256-ruZHDdAzcAoakfGbXPf+Z0eJg9ys0HzGEl+eUz4n7cg=";
   };
 in
 buildPythonPackage {
