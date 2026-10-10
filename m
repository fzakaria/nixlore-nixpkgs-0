From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] python3Packages.boto3-stubs: 1.43.110 -> 1.43.111
Date: Sat, 10 Oct 2026 07:45:00 +0000
Message-ID: <572376.patch.af56ebceff1d@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/af56ebceff1ddff9fc5da9f97a7d8c1bd9cb0a24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index c350f23a5d40..84c948a8951b 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.110";
+  version = "1.43.111";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-VmoZOMFYxDi2WxGHsZWJHcwxRWnWTk1ZxR3BisjTjKU=";
+    hash = "sha256-MmCWfKJAv9wWnY1INQ5bJMziyEvBH0x/TMs5Ve2Qhwc=";
   };
 
   build-system = [ setuptools ];
