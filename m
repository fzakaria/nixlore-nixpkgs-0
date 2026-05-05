From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.univers: 31.1.0 -> 32.0.1
Date: Tue, 05 May 2026 04:25:04 +0000
Message-ID: <516732.patch.34b4680b8f3d@nixpkgs.nixlore.dev>
In-Reply-To: <516732@nixpkgs.nixlore.dev>
References: <516732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516732/commits/34b4680b8f3dd2d3729a35dacc6c9c71bad92872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/univers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
index b34940307b12..c6dec0de94cc 100644
--- a/pkgs/development/python-modules/univers/default.nix
+++ b/pkgs/development/python-modules/univers/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "univers";
-  version = "31.1.0";
+  version = "32.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XGF+3QNlfwLdqoTbC2ahETSqYE/gSwbnyChIPwicnaY=";
+    hash = "sha256-+uGHJF9yvuFYHymwsLbpBwSbLqE24+Ur+Njtv+8Q5/A=";
   };
 
   build-system = [
