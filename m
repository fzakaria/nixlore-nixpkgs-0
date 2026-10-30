From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] python3Packages.python-magnumclient: 4.10.0 -> 5.0.0
Date: Fri, 30 Oct 2026 11:21:29 +0000
Message-ID: <580938.patch.1dfc4bdb6371@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/1dfc4bdb6371f46b679ceaaae120f83e3b05c294
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-magnumclient/compare/4.10.0...5.0.0
---
 .../python-modules/python-magnumclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-magnumclient/default.nix b/pkgs/development/python-modules/python-magnumclient/default.nix
index 77e53a1e44d5..7a3741ce5188 100644
--- a/pkgs/development/python-modules/python-magnumclient/default.nix
+++ b/pkgs/development/python-modules/python-magnumclient/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-magnumclient";
-  version = "4.10.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-magnumclient";
     tag = finalAttrs.version;
-    hash = "sha256-kOnx2Fsx6WK7Z3z7O6so1LOjjyPiEB0jDFzOl7WlMS0=";
+    hash = "sha256-ZEDGXpXrTHcEzbRZF3cFVMVt8UN+x5jNCFHWJfL1M0o=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
