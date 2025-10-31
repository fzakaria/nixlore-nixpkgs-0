From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deebot-client: 15.1.0 -> 16.1.0
Date: Fri, 31 Oct 2025 06:04:26 +0000
Message-ID: <457168.patch.914e8c36ab5d@nixpkgs.nixlore.dev>
In-Reply-To: <457168@nixpkgs.nixlore.dev>
References: <457168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457168/commits/914e8c36ab5dc9b1b8f02649b66e7383660abed1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeebotUniverse/client.py/compare/15.1.0...16.1.0

Changelog: https://github.com/DeebotUniverse/client.py/releases/tag/16.1.0
---
 pkgs/development/python-modules/deebot-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 13bcf901bdca..37b427c683c1 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "deebot-client";
-  version = "15.1.0";
+  version = "16.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -30,12 +30,12 @@ buildPythonPackage rec {
     owner = "DeebotUniverse";
     repo = "client.py";
     tag = version;
-    hash = "sha256-ey7xr9ejDFwfSNwhNBmI2/oJ6zoeAmyTsByxLQ3MQe4=";
+    hash = "sha256-cT5fBqN6cqpZ8M8PlI0Yy77eR0IGU61afZMV6zcne1Q=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-28Rkm5doYRtrH+Rc64gYxzNwVjBaGzLTynej8OwBqVg=";
+    hash = "sha256-sVuTpZufqgp6d36n/ehDBafKUZ6puNovzqrwbrw2Ypw=";
   };
 
   pythonRelaxDeps = [
