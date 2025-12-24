From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rendercv-fonts: 0.4.0 -> 0.5.1
Date: Wed, 24 Dec 2025 07:14:34 +0000
Message-ID: <473789.patch.90eaf4c320dc@nixpkgs.nixlore.dev>
In-Reply-To: <473789@nixpkgs.nixlore.dev>
References: <473789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473789/commits/90eaf4c320dc0b24e9aa7746486bfcd4a89eb538
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rendercv-fonts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercv-fonts/default.nix b/pkgs/development/python-modules/rendercv-fonts/default.nix
index 570aeb766933..798262ffe6b7 100644
--- a/pkgs/development/python-modules/rendercv-fonts/default.nix
+++ b/pkgs/development/python-modules/rendercv-fonts/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "rendercv-fonts";
-  version = "0.4.0";
+  version = "0.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "rendercv";
     repo = "rendercv-fonts";
     tag = "v${version}";
-    hash = "sha256-fQ9iNN3hRCrhut+1F6q3dJEWoKUQyPol0/SyTPUPK1c=";
+    hash = "sha256-rwMiDoa/93FY3DFDxzR3sPyB8tCJzOnNbMZq8mBcx7M=";
   };
 
   build-system = [ hatchling ];
