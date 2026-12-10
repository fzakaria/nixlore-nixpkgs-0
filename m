From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.colcon-ros-domain-id-coordinator: 0.2.4 -> 0.2.5
Date: Thu, 10 Dec 2026 17:37:38 +0000
Message-ID: <600436.patch.07edb2c34728@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/07edb2c34728854b9cd342c3d5134d6685c1805a
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-ros-domain-id-coordinator/default.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
index 7fd25130331d..732b659f04b0 100644
--- a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
+++ b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "colcon-ros-domain-id-coordinator";
-  version = "0.2.4";
+  version = "0.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-ros-domain-id-coordinator";
     tag = finalAttrs.version;
-    hash = "sha256-B7BBBng/fODqVtneVgjoPgU6Cyon66PQa2QcGuRLfFU=";
+    hash = "sha256-7h2VPxUXN+r9aYgH1JHxPyDBkn4fBI2aGE+PHOROk1M=";
   };
   build-system = [ setuptools ];
 
