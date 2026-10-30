From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cantools: 41.4.3 -> 45.1.2
Date: Fri, 30 Oct 2026 21:35:42 +0000
Message-ID: <581148.patch.2c903e09ad8e@nixpkgs.nixlore.dev>
In-Reply-To: <581148@nixpkgs.nixlore.dev>
References: <581148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581148/commits/2c903e09ad8e762160b1657704a779bd1b641f8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cantools/cantools/releases/tag/45.1.2
---
 pkgs/development/python-modules/cantools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
index c1fec10c3dd6..733f8936927e 100644
--- a/pkgs/development/python-modules/cantools/default.nix
+++ b/pkgs/development/python-modules/cantools/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cantools";
-  version = "41.4.3";
+  version = "45.1.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-pGYo2pWo13KyNcaEhwyzLVNLl9LQ68erB5+E1N9aKeU=";
+    hash = "sha256-yfkFmukCiQIGXV/ER4codJ4ngV9VSOaySfljNQ2BLo4=";
   };
 
   build-system = [
