From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonpath-python: 1.1.4 -> 1.1.5
Date: Sun, 22 Mar 2026 23:36:17 +0000
Message-ID: <502344.patch.c8c61d66c346@nixpkgs.nixlore.dev>
In-Reply-To: <502344@nixpkgs.nixlore.dev>
References: <502344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502344/commits/c8c61d66c346b2ea87825f4fdabab8bfa7c74644
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonpath-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
index 41807a3ef89b..3b3ca106f7e4 100644
--- a/pkgs/development/python-modules/jsonpath-python/default.nix
+++ b/pkgs/development/python-modules/jsonpath-python/default.nix
@@ -8,12 +8,12 @@
 }:
 buildPythonPackage rec {
   pname = "jsonpath-python";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
   src = fetchPypi {
     inherit version;
     pname = "jsonpath_python";
-    hash = "sha256-uz4ThU5IB8B4oVA64th8IRuL/02bQLZFXtWDs7UKf90=";
+    hash = "sha256-zuou/Z5WrdCTMKLJYx6j1VKXuWGTSMEFXlv7nLC4xTg=";
   };
   build-system = [ hatchling ];
   nativeCheckInputs = [
