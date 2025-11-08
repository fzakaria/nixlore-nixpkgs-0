From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.apscheduler: add meta.changelog
Date: Sat, 08 Nov 2025 17:08:02 +0000
Message-ID: <459810.patch.95acb919e1f4@nixpkgs.nixlore.dev>
In-Reply-To: <459810@nixpkgs.nixlore.dev>
References: <459810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459810/commits/95acb919e1f4daf5d6e694c1719a2e80c55129da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apscheduler/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apscheduler/default.nix b/pkgs/development/python-modules/apscheduler/default.nix
index f11fe2e37d8e..df2323ee730f 100644
--- a/pkgs/development/python-modules/apscheduler/default.nix
+++ b/pkgs/development/python-modules/apscheduler/default.nix
@@ -69,10 +69,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "apscheduler" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/agronholm/apscheduler/releases/tag/${src.tag}";
     description = "Library that lets you schedule your Python code to be executed";
     homepage = "https://github.com/agronholm/apscheduler";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
