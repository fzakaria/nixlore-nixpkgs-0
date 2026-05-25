From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brotlicffi: 1.2.0.0 -> 1.2.0.1
Date: Mon, 25 May 2026 20:42:32 +0000
Message-ID: <524188.patch.91ef7c7275f9@nixpkgs.nixlore.dev>
In-Reply-To: <524188@nixpkgs.nixlore.dev>
References: <524188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524188/commits/91ef7c7275f9a93ad1c7f8d3ea5cb79fd04523ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-hyper/brotlicffi/compare/v1.2.0.0...v1.2.0.1

Changelog: https://github.com/python-hyper/brotlicffi/blob/v1.2.0.1/HISTORY.rst
---
 pkgs/development/python-modules/brotlicffi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 7195cff91307..03cf43842f9b 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "brotlicffi";
-  version = "1.2.0.0";
+  version = "1.2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-hyper";
     repo = "brotlicffi";
     tag = "v${version}";
-    hash = "sha256-3/68qBfsFtH+7h3gPxUdkyHwG6qLbh+bVLrxzsb3bc4=";
+    hash = "sha256-NRPjTtAlsDohdn5PQ6TOYCrm2xlU9mpfMIplNv4zVMk=";
   };
 
   build-system = [ setuptools ];
