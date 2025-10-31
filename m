From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.unicrypto: 0.0.11 -> 0.0.12
Date: Fri, 31 Oct 2025 22:11:21 +0000
Message-ID: <457367.patch.243fb2e8c78d@nixpkgs.nixlore.dev>
In-Reply-To: <457367@nixpkgs.nixlore.dev>
References: <457367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457367/commits/243fb2e8c78dc44ecea47c0103f5bc2442adce39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skelsec/unicrypto/compare/0.0.11...0.0.12

Changelog: https://github.com/skelsec/unicrypto/releases/tag/0.0.12
---
 pkgs/development/python-modules/unicrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unicrypto/default.nix b/pkgs/development/python-modules/unicrypto/default.nix
index cfcc15be66cb..2c1b9c4af3b7 100644
--- a/pkgs/development/python-modules/unicrypto/default.nix
+++ b/pkgs/development/python-modules/unicrypto/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "unicrypto";
-  version = "0.0.11";
+  version = "0.0.12";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "skelsec";
     repo = "unicrypto";
     tag = version;
-    hash = "sha256-quMh4yQSqbwZwWTJYxW/4F0k2c2nh82FEiNCSeQzhvo=";
+    hash = "sha256-RYwovFMalBNDPDEVjQ/8/N7DkOMiyeEQ5ESdgCK8RW8=";
   };
 
   propagatedBuildInputs = [
