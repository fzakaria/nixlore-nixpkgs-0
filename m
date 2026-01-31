From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.irm-kmi-api: 1.1.0 -> 1.1.1
Date: Sat, 31 Jan 2026 00:31:00 +0000
Message-ID: <485513.patch.1e9af07b2270@nixpkgs.nixlore.dev>
In-Reply-To: <485513@nixpkgs.nixlore.dev>
References: <485513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485513/commits/1e9af07b227090df576733f86d4642ec8f680af8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/irm-kmi-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/irm-kmi-api/default.nix b/pkgs/development/python-modules/irm-kmi-api/default.nix
index 91e32ab59695..c37213c348c9 100644
--- a/pkgs/development/python-modules/irm-kmi-api/default.nix
+++ b/pkgs/development/python-modules/irm-kmi-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "irm-kmi-api";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdejaegh";
     repo = "irm-kmi-api";
     tag = version;
-    hash = "sha256-E8lf2TpeA91mRbxXYCsuum0mJdE5XLXX0l8CKEl5SFw=";
+    hash = "sha256-RJMIXisgG4ybynsm7kCrN8zOU0EJv7a1Q74l+edxH/E=";
   };
 
   build-system = [ setuptools ];
