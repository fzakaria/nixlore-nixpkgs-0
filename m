From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.electrum-aionostr: 0.0.11 -> 0.1.0
Date: Fri, 12 Dec 2025 20:04:02 +0000
Message-ID: <470231.patch.f4f6022e3b7b@nixpkgs.nixlore.dev>
In-Reply-To: <470231@nixpkgs.nixlore.dev>
References: <470231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470231/commits/f4f6022e3b7bd66813a21edb4600a9ffe8ab86a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/electrum-aionostr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/electrum-aionostr/default.nix b/pkgs/development/python-modules/electrum-aionostr/default.nix
index 93ff8e024733..d39f95fcb5da 100644
--- a/pkgs/development/python-modules/electrum-aionostr/default.nix
+++ b/pkgs/development/python-modules/electrum-aionostr/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "electrum-aionostr";
-  version = "0.0.11";
+  version = "0.1.0";
   pyproject = true;
   build-system = [ setuptools ];
 
   src = fetchPypi {
     pname = "electrum_aionostr";
     inherit version;
-    hash = "sha256-DusdAeVdS6ssEWJolloLLBFJBlnpaf2GTEUxBFWLz4E=";
+    hash = "sha256-N3T46DEjiCcuEIUahpyfTT1KVNjVZIUcNuLcQCl77IQ=";
   };
 
   dependencies = [
