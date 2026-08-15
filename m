From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netio: 1.0.13 -> 2.0.1
Date: Sat, 15 Aug 2026 18:50:13 +0000
Message-ID: <553062.patch.43edcfa43f5f@nixpkgs.nixlore.dev>
In-Reply-To: <553062@nixpkgs.nixlore.dev>
References: <553062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553062/commits/43edcfa43f5fe55f86ab6d2c798c7052cc0f4430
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
