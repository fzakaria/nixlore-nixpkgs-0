From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rns: 1.6.1 -> 1.6.2
Date: Tue, 08 Dec 2026 06:29:45 +0000
Message-ID: <599084.patch.6f8f9902bd37@nixpkgs.nixlore.dev>
In-Reply-To: <599084@nixpkgs.nixlore.dev>
References: <599084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599084/commits/6f8f9902bd376879bc50d8e754efe8f50f9bf150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 03f38f23a920..3963929ed35e 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rns";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "rns";
     version = finalAttrs.version;
-    hash = "sha256-fwdWOouH3XUKXy8xD4N+Qv++tYGEabIpVv4sYMcO+wA=";
+    hash = "sha256-WYxPUh+TS5eiHYVjV6jjQGNiXBXIAQSG7FR5jX6OX3A=";
   };
 
   patches = [
