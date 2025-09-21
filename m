From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elasticsearch8: 8.19.0 -> 8.19.1
Date: Sun, 21 Sep 2025 06:32:49 +0000
Message-ID: <444869.patch.56e7fde1cbea@nixpkgs.nixlore.dev>
In-Reply-To: <444869@nixpkgs.nixlore.dev>
References: <444869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444869/commits/56e7fde1cbea399135ca2b20fd019cea603dad32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elasticsearch8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch8/default.nix b/pkgs/development/python-modules/elasticsearch8/default.nix
index 185993a39f13..2eabcd7bd1a6 100644
--- a/pkgs/development/python-modules/elasticsearch8/default.nix
+++ b/pkgs/development/python-modules/elasticsearch8/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "elasticsearch8";
-  version = "8.19.0";
+  version = "8.19.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7D4M4iw+d2Ok21twUxX/PKDxtC6++bPicYI18jrHlY0=";
+    hash = "sha256-/JkH60q7zk792R3IRo/DylOd8xVSqEgH1/KmXFPdy2U=";
   };
 
   build-system = [ hatchling ];
