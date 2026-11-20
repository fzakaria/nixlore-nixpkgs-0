From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.rns: 1.6.0 -> 1.6.1
Date: Fri, 20 Nov 2026 20:46:48 +0000
Message-ID: <590991.patch.5a47055d8db1@nixpkgs.nixlore.dev>
In-Reply-To: <590991@nixpkgs.nixlore.dev>
References: <590991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590991/commits/5a47055d8db104190f96f4eef7d987f9240cbfea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/markqvist/Reticulum/blob/1.6.1/Changelog.md
---
 pkgs/development/python-modules/rns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 1202ba640a15..f5c419350e08 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rns";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "rns";
     version = finalAttrs.version;
-    hash = "sha256-qpnVUNrNDIldgcrG0HQPvY6JvbPUUsVVpR7yMFpuXk0=";
+    hash = "sha256-fwdWOouH3XUKXy8xD4N+Qv++tYGEabIpVv4sYMcO+wA=";
   };
 
   patches = [
