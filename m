From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-otcextensions: 0.34.2 -> 0.34.3
Date: Thu, 09 Jul 2026 04:37:49 +0000
Message-ID: <539822.patch.00016f5a763e@nixpkgs.nixlore.dev>
In-Reply-To: <539822@nixpkgs.nixlore.dev>
References: <539822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539822/commits/00016f5a763ea8823c8679d8522f083e1285b8bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-otcextensions/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
index 2eeecc6aa68a..037bd5a6c6b6 100644
--- a/pkgs/development/python-modules/python-otcextensions/default.nix
+++ b/pkgs/development/python-modules/python-otcextensions/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "python-otcextensions";
-  version = "0.34.2";
+  version = "0.34.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opentelekomcloud";
     repo = "python-otcextensions";
     tag = version;
-    hash = "sha256-XfHkKv8KCyUFEw93S7S2LsEDekkMh0kllY/GFB/ta8Y=";
+    hash = "sha256-Kk1WmyquSZ7H52YNYEMM8woq3mYDuZ/2Ut+w0hESOzw=";
   };
 
   env.PBR_VERSION = version;
