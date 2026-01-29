From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awkward: 2.8.11 -> 2.8.12
Date: Thu, 29 Jan 2026 03:42:16 +0000
Message-ID: <484960.patch.9d88d002a210@nixpkgs.nixlore.dev>
In-Reply-To: <484960@nixpkgs.nixlore.dev>
References: <484960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484960/commits/9d88d002a210f9b1e3182f7748a0764fb9b13784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 276d23220712..7e67fee34e7a 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "awkward";
-  version = "2.8.11";
+  version = "2.8.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "awkward";
     tag = "v${version}";
-    hash = "sha256-76DeL/KIna8Hd9eukCzuRXKO+awkbpc4trCeKTSfGmA=";
+    hash = "sha256-x+DSjNY2DfVq2+JYp/bCsfKOULLxKYGqgIVacfs5Se8=";
   };
 
   build-system = [
