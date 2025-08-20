From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.unicrypto: 0.0.10 -> 0.0.11
Date: Wed, 20 Aug 2025 11:34:20 +0000
Message-ID: <435238.patch.d85a1150097a@nixpkgs.nixlore.dev>
In-Reply-To: <435238@nixpkgs.nixlore.dev>
References: <435238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435238/commits/d85a1150097a32c230a180c4e4c20959e8f66e29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skelsec/unicrypto/compare/0.0.10...0.0.11

Changelog: https://github.com/skelsec/unicrypto/releases/tag/0.0.11
---
 pkgs/development/python-modules/unicrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unicrypto/default.nix b/pkgs/development/python-modules/unicrypto/default.nix
index b5d907ea3798..cfcc15be66cb 100644
--- a/pkgs/development/python-modules/unicrypto/default.nix
+++ b/pkgs/development/python-modules/unicrypto/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "unicrypto";
-  version = "0.0.10";
+  version = "0.0.11";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "skelsec";
     repo = "unicrypto";
     tag = version;
-    hash = "sha256-mZEnYVM5r4utiGwM7bp2SwaDjYsH8AR/Qm5UdPNke0w=";
+    hash = "sha256-quMh4yQSqbwZwWTJYxW/4F0k2c2nh82FEiNCSeQzhvo=";
   };
 
   propagatedBuildInputs = [
