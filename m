From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykodi: 0.2.7 -> 0.7.0
Date: Sun, 15 Nov 2026 03:31:49 +0000
Message-ID: <588457.patch.a09798efa8e6@nixpkgs.nixlore.dev>
In-Reply-To: <588457@nixpkgs.nixlore.dev>
References: <588457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588457/commits/a09798efa8e694409cff242442c96cbd5e88af0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykodi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykodi/default.nix b/pkgs/development/python-modules/pykodi/default.nix
index 17e04de1a73e..f8eb69785a78 100644
--- a/pkgs/development/python-modules/pykodi/default.nix
+++ b/pkgs/development/python-modules/pykodi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pykodi";
-  version = "0.2.7";
+  version = "0.7.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2fFkbZZ3RXMolaaGpkvvVfSYtNNB1bTsoRCin3GnVKM=";
+    hash = "sha256-btLDPm57rvqLIeAWGU83huFGXwD3KcL1hJesnS4rcU4=";
   };
 
   propagatedBuildInputs = [
