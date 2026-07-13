From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.pyecotrend-ista: ignore unused snapshot
Date: Mon, 13 Jul 2026 09:36:43 +0000
Message-ID: <541370.patch.c02cec4fdb91@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/c02cec4fdb91d075818b88fd76b799c5ab4e79a3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyecotrend-ista/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyecotrend-ista/default.nix b/pkgs/development/python-modules/pyecotrend-ista/default.nix
index c281eb080388..7f0f59e7ed0b 100644
--- a/pkgs/development/python-modules/pyecotrend-ista/default.nix
+++ b/pkgs/development/python-modules/pyecotrend-ista/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  pytestFlags = [
+    "--snapshot-warn-unused"
+  ];
+
   pythonImportsCheck = [ "pyecotrend_ista" ];
 
   meta = {
