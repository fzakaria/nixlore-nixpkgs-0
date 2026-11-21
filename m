From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-ros-domain-id-coordinator: 0.2.4 -> 0.2.5
Date: Sat, 21 Nov 2026 05:12:38 +0000
Message-ID: <591164.patch.1f1befe982ad@nixpkgs.nixlore.dev>
In-Reply-To: <591164@nixpkgs.nixlore.dev>
References: <591164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591164/commits/1f1befe982adaebda7107f3912dc3029fdc9679c
X-GitHub-Login: r-ryantm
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
 
