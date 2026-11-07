From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rns: 1.5.7 -> 1.6.0
Date: Sat, 07 Nov 2026 17:49:50 +0000
Message-ID: <584607.patch.d9d7eea0bbe2@nixpkgs.nixlore.dev>
In-Reply-To: <584607@nixpkgs.nixlore.dev>
References: <584607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584607/commits/d9d7eea0bbe223b25b40c76eef6cafa32aaadf30
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/markqvist/Reticulum/blob/1.6.0/Changelog.md
---
 pkgs/development/python-modules/rns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 36055bac462c..1202ba640a15 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rns";
-  version = "1.5.7";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "rns";
     version = finalAttrs.version;
-    hash = "sha256-K7SCMuChC1myshtg52WSNiIQzavTQ9e5ejvxq6It2Hk=";
+    hash = "sha256-qpnVUNrNDIldgcrG0HQPvY6JvbPUUsVVpR7yMFpuXk0=";
   };
 
   patches = [
