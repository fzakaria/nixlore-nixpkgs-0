From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fabric: 3.2.2 -> 3.2.3
Date: Mon, 06 Apr 2026 15:15:13 +0000
Message-ID: <507293.patch.74b33ba41fba@nixpkgs.nixlore.dev>
In-Reply-To: <507293@nixpkgs.nixlore.dev>
References: <507293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507293/commits/74b33ba41fbae2ead356807b854c80bc428c4cf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index ada40a9ba905..b2f7013432be 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "fabric";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabric";
     repo = "fabric";
     tag = version;
-    hash = "sha256-7qC2UuI0RP5xlKIYSz1sLyK/nQYegXOou1mlJYFk7M0=";
+    hash = "sha256-GbZQ6rFKQyJZXYfe9b4j6yjKgAB0ct8AD1xYG0yGZl8=";
   };
 
   build-system = [ setuptools ];
