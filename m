From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dtfabric: 20230520 -> 20251118
Date: Sat, 22 Nov 2025 14:21:16 +0000
Message-ID: <464009.patch.d87780f8ad37@nixpkgs.nixlore.dev>
In-Reply-To: <464009@nixpkgs.nixlore.dev>
References: <464009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464009/commits/d87780f8ad3771abe83cc1893f269d11e5c4036d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtfabric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
index f0fc0b105035..4f15cd1db584 100644
--- a/pkgs/development/python-modules/dtfabric/default.nix
+++ b/pkgs/development/python-modules/dtfabric/default.nix
@@ -8,12 +8,12 @@
 }:
 buildPythonPackage rec {
   pname = "dtfabric";
-  version = "20230520";
+  version = "20251118";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rJPBEe/eAQ7OPPZHeFbomkb8ca3WTheDhs/ic6GohVM=";
+    hash = "sha256-v2qsZtqGb40p5/Q1IGhI+prMCkuruxFB0BTMORKzmX4=";
   };
 
   build-system = [ setuptools ];
