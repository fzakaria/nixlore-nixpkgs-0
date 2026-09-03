From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.netio: 1.0.13 -> 2.0.1
Date: Thu, 03 Sep 2026 22:33:59 +0000
Message-ID: <559678.patch.98253afe5e33@nixpkgs.nixlore.dev>
In-Reply-To: <559678@nixpkgs.nixlore.dev>
References: <559678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559678/commits/98253afe5e33e1d9acc6406a170b95469f54278a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netio/default.nix b/pkgs/development/python-modules/netio/default.nix
index 9b04bf2e6595..040156def01b 100644
--- a/pkgs/development/python-modules/netio/default.nix
+++ b/pkgs/development/python-modules/netio/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "netio";
-  version = "1.0.13";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netioproducts";
     repo = "PyNetio";
     tag = "v${version}";
-    hash = "sha256-s/X2WGhQXYsbo+ZPpkVSF/vclaThYYNHu0UY0yCnfPA=";
+    hash = "sha256-OmYSa8boZPAqw1PXc3BmLAxGiNgnAYiXbHTk5QF/5b8=";
   };
 
   nativeBuildInputs = [
