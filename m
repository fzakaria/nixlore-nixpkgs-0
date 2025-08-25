From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-ros-domain-id-coordinator: 0.2.1 -> 0.2.4
Date: Mon, 25 Aug 2025 06:45:23 +0000
Message-ID: <436689.patch.9eb64ce44a89@nixpkgs.nixlore.dev>
In-Reply-To: <436689@nixpkgs.nixlore.dev>
References: <436689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436689/commits/9eb64ce44a896ff66392212a93e64561d0034675
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-ros-domain-id-coordinator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
index 0718a4af348c..02ffcfc4fe5a 100644
--- a/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
+++ b/pkgs/development/python-modules/colcon-ros-domain-id-coordinator/default.nix
@@ -13,7 +13,7 @@
 }:
 buildPythonPackage {
   pname = "colcon-ros-domain-id-coordinator";
-  version = "0.2.1";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
