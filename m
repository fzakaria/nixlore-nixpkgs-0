From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.misoc: 0.12-unstable-202{4-05-14 -> 5-10-03}
Date: Sat, 27 Sep 2025 12:57:58 +0000
Message-ID: <446634.patch.0d05e707532d@nixpkgs.nixlore.dev>
In-Reply-To: <446634@nixpkgs.nixlore.dev>
References: <446634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446634/commits/0d05e707532d25996bd90d98a5eb467d1da9388f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index 6696e1d726ab..74d73dc5c964 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage {
   pname = "misoc";
-  version = "0.12-unstable-2024-05-14";
+  version = "0.12-unstable-2025-10-03";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "m-labs";
     repo = "misoc";
-    rev = "fea9de558c730bc394a5936094ae95bb9d6fa726";
-    hash = "sha256-zZ9LnUwvTvBL9iNFfmNTklQnd0I4PmV0BApMSblTnc0=";
+    rev = "59043e979f78934f2c2f99ac417c65aa0c7be0b9";
+    hash = "sha256-dXamAZkLdTC9UeZV6biipsZN4LHO+ZLoXV4LO+L7HTM=";
   };
 
   dependencies = [
