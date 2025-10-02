From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.whoisdomain: 1.20250220.2 -> 1.20250929.1
Date: Thu, 02 Oct 2025 09:14:57 +0000
Message-ID: <447951.patch.2dbab0905186@nixpkgs.nixlore.dev>
In-Reply-To: <447951@nixpkgs.nixlore.dev>
References: <447951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447951/commits/2dbab090518649048963f1f4a6fdd47af05ccaae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whoisdomain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index 1ee3beca0fc0..43082cdc760a 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "whoisdomain";
-  version = "1.20250220.2";
+  version = "1.20250929.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "mboot-github";
     repo = "WhoisDomain";
     tag = version;
-    hash = "sha256-/f5zV0vgjOIIux4e0mXeFSfY8cNpfGkfeCs3djla2zM=";
+    hash = "sha256-dyppd/6cBIkiiGm4S3khaNZ2DDyRrxWjeMqGYOMZ9YM=";
   };
 
   nativeBuildInputs = [ hatchling ];
