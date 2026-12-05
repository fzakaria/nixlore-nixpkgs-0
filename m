From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trl: 1.18.2 -> 1.19.0
Date: Sat, 05 Dec 2026 06:43:35 +0000
Message-ID: <597821.patch.cfac5c2a0ce1@nixpkgs.nixlore.dev>
In-Reply-To: <597821@nixpkgs.nixlore.dev>
References: <597821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597821/commits/cfac5c2a0ce1597d83a0a13b5647d3c1796f55a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
index 31f8ce4769a3..120ae1028c8d 100644
--- a/pkgs/development/python-modules/trl/default.nix
+++ b/pkgs/development/python-modules/trl/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trl";
-  version = "1.18.2";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "trl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VRABwKwCyy4C7NrkpYu5qPlz5aRmSc/wGq3AFtO6w34=";
+    hash = "sha256-QX8lVDsnSADNsLZlZ3Euwj8X4BiwSvHHRIYu6te032o=";
   };
 
   build-system = [ setuptools ];
