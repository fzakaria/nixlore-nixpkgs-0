From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-statemachine: 3.2.0 -> 3.2.1
Date: Mon, 10 Aug 2026 01:58:08 +0000
Message-ID: <550976.patch.4ca553fdfe08@nixpkgs.nixlore.dev>
In-Reply-To: <550976@nixpkgs.nixlore.dev>
References: <550976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550976/commits/4ca553fdfe08879226f3e720ee1fc47a9800ae2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4b596aab692083c90c90123d0840137fb94605a)
---
 .../python-modules/python-statemachine/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
index f9158c1ee067..ff83985c6761 100644
--- a/pkgs/development/python-modules/python-statemachine/default.nix
+++ b/pkgs/development/python-modules/python-statemachine/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-statemachine";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "python_statemachine";
     inherit (finalAttrs) version;
-    hash = "sha256-RLmMubsQgYke9u+pB8gh0FyuUxSiuZcT5W1Wqcli3gg=";
+    hash = "sha256-3/NmgsqwC6f3l+AevdkMTbssLgD+fPzJ+Sb2PFAmZQc=";
   };
 
   build-system = [ hatchling ];
