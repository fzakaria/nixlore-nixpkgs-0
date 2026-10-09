From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ruida-pa: 0.20.4 -> 0.22.0
Date: Fri, 09 Oct 2026 12:57:25 +0000
Message-ID: <572114.patch.15ba94a44988@nixpkgs.nixlore.dev>
In-Reply-To: <572114@nixpkgs.nixlore.dev>
References: <572114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572114/commits/15ba94a44988901c97248e006e168985dc8a589a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruida-pa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ruida-pa/default.nix b/pkgs/development/python-modules/ruida-pa/default.nix
index 0fd86c48bf3c..1b344d952392 100644
--- a/pkgs/development/python-modules/ruida-pa/default.nix
+++ b/pkgs/development/python-modules/ruida-pa/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "ruida-pa";
-  version = "0.20.4";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ruida_pa";
     inherit version;
-    hash = "sha256-qvIdg0qkOmIn0ydapleONZHazueO6jzcB+PpsuiW02w=";
+    hash = "sha256-+O1lB9N5xPWU5EZRkj6Eo54Vvp6H4h/GdXUt1rWJesc=";
   };
 
   build-system = [ setuptools ];
