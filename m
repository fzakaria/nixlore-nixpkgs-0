From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycfmodel: 2.1.4 -> 2.1.5
Date: Wed, 11 Nov 2026 23:19:28 +0000
Message-ID: <586963.patch.08e9bbbd1a7d@nixpkgs.nixlore.dev>
In-Reply-To: <586963@nixpkgs.nixlore.dev>
References: <586963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586963/commits/08e9bbbd1a7df60fa19112d1add980806bf3e1ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycfmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index 43ccceed1023..9fd821632efe 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycfmodel";
-  version = "2.1.4";
+  version = "2.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "pycfmodel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zp1btMvxl+CY9CywWfYULjppgH12gYBq5sxN70dDAXw=";
+    hash = "sha256-82FDg2qLmgrMlS3P+OcAPL0ULEajv463DLgVaToQ4gs=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
