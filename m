From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] python3Packages.python-swiftclient: 4.10.0 -> 4.11.0
Date: Fri, 30 Oct 2026 11:21:33 +0000
Message-ID: <580938.patch.e8b2c510efe7@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/e8b2c510efe7654cd54ded0d0ae5ef3033be6d5f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-swiftclient/compare/4.10.0...4.11.0
---
 .../development/python-modules/python-swiftclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index de6d3f3cde01..f4948c8e01d2 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-swiftclient";
-  version = "4.10.0";
+  version = "4.11.0";
   pyproject = true;
 
   build-system = [
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     owner = "openstack";
     repo = "python-swiftclient";
     tag = finalAttrs.version;
-    hash = "sha256-G3o9R3+hDQgvSnmle0paZo/KV56OMU38tIXqUJGmUaQ=";
+    hash = "sha256-/X/QQ8Sx+ndT45Y0ZEdvW94lUS15dyJ8/LaGhNhG3ZQ=";
   };
 
   nativeBuildInputs = [
