From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.traits: 7.1.0 -> 7.3.0
Date: Thu, 01 Oct 2026 11:10:01 +0000
Message-ID: <568985.patch.b57aa61e4bb6@nixpkgs.nixlore.dev>
In-Reply-To: <568985@nixpkgs.nixlore.dev>
References: <568985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568985/commits/b57aa61e4bb626225395f9b24d0827508f45a9ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index 2de1b37160a2..7a6bc05d78f6 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "traits";
-  version = "7.1.0";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-r0d1dH4R4F/+E9O6Rj2S9n8fPRqeT0a6M6ROoisMlkQ=";
+    hash = "sha256-4GLahv9ANEPDcMX3Sy1YuTmNPnWsnXxkuiwGkBqIgTM=";
   };
 
   build-system = [ setuptools ];
