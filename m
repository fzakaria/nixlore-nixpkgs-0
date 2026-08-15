From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.shtab: remove unused pytest-timeout dep
Date: Sat, 15 Aug 2026 16:07:52 +0000
Message-ID: <553025.patch.ec85496bc62c@nixpkgs.nixlore.dev>
In-Reply-To: <553025@nixpkgs.nixlore.dev>
References: <553025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553025/commits/ec85496bc62c983a83d96b3fb5d2bb527c416a48
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index 42be50a7ff6c..66409183b9d6 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytest-timeout,
   pytestCheckHook,
   pytest-cov-stub,
   setuptools,
@@ -29,7 +28,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     bashInteractive
-    pytest-timeout
     pytestCheckHook
     pytest-cov-stub
   ];
