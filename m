From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentsne: 1.0.2 -> 1.0.3
Date: Fri, 29 Aug 2025 11:03:35 +0000
Message-ID: <438220.patch.db901226ac05@nixpkgs.nixlore.dev>
In-Reply-To: <438220@nixpkgs.nixlore.dev>
References: <438220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438220/commits/db901226ac0549cb71a2ee933e0d6db7163e9e42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opentsne/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
index b6f10139f160..be51bcb4d607 100644
--- a/pkgs/development/python-modules/opentsne/default.nix
+++ b/pkgs/development/python-modules/opentsne/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentsne";
-    version = "1.0.2";
+    version = "1.0.3";
     pyproject = true;
 
     disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ let
       owner = "pavlin-policar";
       repo = "openTSNE";
       tag = "v${version}";
-      hash = "sha256-e1YXF9cdguzcEW0KanIHYlZQiUc+FH8IVOaPshAswco=";
+      hash = "sha256-dJM8hv85ST5qGo/oZVr/MgIHGPGpZ+ajaUL7pfSJLAg=";
     };
 
     build-system = [
