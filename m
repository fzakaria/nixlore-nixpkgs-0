From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-synapse-artifacts: 0.21.0 -> 0.22.0
Date: Mon, 30 Mar 2026 00:33:31 +0000
Message-ID: <504848.patch.703a589ec371@nixpkgs.nixlore.dev>
In-Reply-To: <504848@nixpkgs.nixlore.dev>
References: <504848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504848/commits/703a589ec3718eadb59a83b4e775002e44c56b5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-synapse-artifacts/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
index 50955194f74a..f85680118c80 100644
--- a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
+++ b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-synapse-artifacts";
-  version = "0.21.0";
+  version = "0.22.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "azure_synapse_artifacts";
     inherit version;
-    hash = "sha256-1+N1Fs+FaeA8YE2SHjQH1xQM91I7Z7Z/dXyvmZ48juc=";
+    hash = "sha256-3cD7Yic4w+q3RlzkKM+gzUGtAahw+9RTYeTVjRdcYjw=";
   };
 
   propagatedBuildInputs = [
