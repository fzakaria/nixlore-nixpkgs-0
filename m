From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hpccm: 23.11.0 -> 25.3.0
Date: Wed, 03 Sep 2025 17:32:54 +0000
Message-ID: <439923.patch.9e0bef3b7310@nixpkgs.nixlore.dev>
In-Reply-To: <439923@nixpkgs.nixlore.dev>
References: <439923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439923/commits/9e0bef3b7310122d081f0424dda2e4e9c3b599c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hpccm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
index 3e51d6e57573..b21643dad9a3 100644
--- a/pkgs/development/python-modules/hpccm/default.nix
+++ b/pkgs/development/python-modules/hpccm/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "hpccm";
-  version = "23.11.0";
+  version = "25.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "NVIDIA";
     repo = "hpc-container-maker";
     tag = "v${version}";
-    hash = "sha256-uB2+1Nc+SgPzB5hJI1L6yD8gn0hGOkIZF6rejq4rYg8=";
+    hash = "sha256-WTV56HMT13ndU2bNC5gyN2Ks3bC53Ad9QhjdYz3CV+U=";
   };
 
   build-system = [ setuptools ];
