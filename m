From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-requests: 0.9.7 -> 1.0a14
Date: Sat, 30 Aug 2025 18:25:30 +0000
Message-ID: <438694.patch.dda7f77308d9@nixpkgs.nixlore.dev>
In-Reply-To: <438694@nixpkgs.nixlore.dev>
References: <438694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438694/commits/dda7f77308d9e4a9d39763cbbdc8a715ef6b82d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework-requests/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-requests/default.nix b/pkgs/development/python-modules/robotframework-requests/default.nix
index 7cb634b02c1e..e00f7b9cf251 100644
--- a/pkgs/development/python-modules/robotframework-requests/default.nix
+++ b/pkgs/development/python-modules/robotframework-requests/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "robotframework-requests";
-  version = "0.9.7";
+  version = "1.0a14";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "MarketSquare";
     repo = "robotframework-requests";
     tag = "v${version}";
-    hash = "sha256-NRhf3delcqUw9vWRPL6pJzpcmRMDou2pHmUHMstF8hw=";
+    hash = "sha256-5iqrFUHC4T2mJ8voiMItmlT2gpkUlJs1Et4udTPbtCs=";
   };
 
   propagatedBuildInputs = [
