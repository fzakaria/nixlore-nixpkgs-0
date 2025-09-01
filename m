From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oci: 2.158.2 -> 2.160.0
Date: Mon, 01 Sep 2025 08:59:45 +0000
Message-ID: <439118.patch.566b6ee0e5b4@nixpkgs.nixlore.dev>
In-Reply-To: <439118@nixpkgs.nixlore.dev>
References: <439118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439118/commits/566b6ee0e5b4b4d9f781a2beee5d454c94a95038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 8a2975e72ebf..b03cfe7928ea 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.158.2";
+  version = "2.160.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-python-sdk";
     tag = "v${version}";
-    hash = "sha256-ofZAfPqT+hApELG4dcCJj246PT6XWy5W2C4u2gGazwY=";
+    hash = "sha256-zd1uDjq4gnAfJlrGzYkvNVs+C5iRLQ4jQUPi+IGboMg=";
   };
 
   pythonRelaxDeps = [
