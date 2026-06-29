From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonpath-python: 1.1.5 -> 1.1.6
Date: Mon, 29 Jun 2026 04:40:09 +0000
Message-ID: <536533.patch.0ce982d9fcc5@nixpkgs.nixlore.dev>
In-Reply-To: <536533@nixpkgs.nixlore.dev>
References: <536533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536533/commits/0ce982d9fcc569f6b3ac5316d89d3ddb6b23f173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c75130cf85a46b04ca233e682412cb280e558f53)
---
 pkgs/development/python-modules/jsonpath-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
index 3b3ca106f7e4..b08e2203447d 100644
--- a/pkgs/development/python-modules/jsonpath-python/default.nix
+++ b/pkgs/development/python-modules/jsonpath-python/default.nix
@@ -8,12 +8,12 @@
 }:
 buildPythonPackage rec {
   pname = "jsonpath-python";
-  version = "1.1.5";
+  version = "1.1.6";
   pyproject = true;
   src = fetchPypi {
     inherit version;
     pname = "jsonpath_python";
-    hash = "sha256-zuou/Z5WrdCTMKLJYx6j1VKXuWGTSMEFXlv7nLC4xTg=";
+    hash = "sha256-3e2ZMrTsQfuHJuCcg6+k5r5hj5OMLbKHzCqBcjxjlnE=";
   };
   build-system = [ hatchling ];
   nativeCheckInputs = [
