From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quart: 0.22.0 -> 0.23.1
Date: Tue, 08 Sep 2026 00:04:41 +0000
Message-ID: <561091.patch.da965c72c3d3@nixpkgs.nixlore.dev>
In-Reply-To: <561091@nixpkgs.nixlore.dev>
References: <561091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561091/commits/da965c72c3d32f603d2568f72235825283e855f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
index 536b4564cc38..9d19eb7d7a2c 100644
--- a/pkgs/development/python-modules/quart/default.nix
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "quart";
-  version = "0.22.0";
+  version = "0.23.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "quart";
     tag = version;
-    hash = "sha256-1rwkrxxk79EB8gkeXNvT2hR37it4H6RqewPxYny/VIs=";
+    hash = "sha256-AFocee/xYXsd88jlL3wttJ+iGXwYZKSPhiFHYUVpHWQ=";
   };
 
   build-system = [ flit-core ];
