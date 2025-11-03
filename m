From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _3llo: fix formatting, qualify lib section
Date: Mon, 03 Nov 2025 15:53:06 +0000
Message-ID: <458139.patch.4af54f44911d@nixpkgs.nixlore.dev>
In-Reply-To: <458139@nixpkgs.nixlore.dev>
References: <458139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458139/commits/4af54f44911da97ba156aca3d25f771ee48fe16e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3llo/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_3/_3llo/package.nix b/pkgs/by-name/_3/_3llo/package.nix
index 45c1e633d050..42ea5c65b4b7 100644
--- a/pkgs/by-name/_3/_3llo/package.nix
+++ b/pkgs/by-name/_3/_3llo/package.nix
@@ -1,4 +1,7 @@
-{ lib, bundlerApp }:
+{
+  lib,
+  bundlerApp,
+}:
 
 bundlerApp {
   pname = "3llo";
@@ -7,9 +10,9 @@ bundlerApp {
 
   exes = [ "3llo" ];
 
-  meta = with lib; {
+  meta = {
     description = "Trello interactive CLI on terminal";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/qcam/3llo";
     maintainers = [ ];
   };
