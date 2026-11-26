From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-homewizard-energy: 10.2.0 -> 10.4.1
Date: Thu, 26 Nov 2026 13:08:46 +0000
Message-ID: <593615.patch.cf6f5a0a22ac@nixpkgs.nixlore.dev>
In-Reply-To: <593615@nixpkgs.nixlore.dev>
References: <593615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593615/commits/cf6f5a0a22ac8f8fd86f619f27068410f8ae188e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-homewizard-energy/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 245f590044e8..4a1695ce2357 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-homewizard-energy";
-  version = "10.2.0";
+  version = "10.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "homewizard";
     repo = "python-homewizard-energy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d81Jjm/ykmqzFR67xaiwFAWuixrNIwm7jNMpA2rg90s=";
+    hash = "sha256-APk8iqyIqzzi28BvB41cHWqx7sDYLbx5/UR5+Q+735Q=";
   };
 
   postPatch = ''
