From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zc-buildout: 5.1.1 -> 5.2.0
Date: Wed, 01 Oct 2025 21:12:21 +0000
Message-ID: <447833.patch.0a0cc8be3af6@nixpkgs.nixlore.dev>
In-Reply-To: <447833@nixpkgs.nixlore.dev>
References: <447833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447833/commits/0a0cc8be3af645537c7b7b713014c76d92ef6952
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zc-buildout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zc-buildout/default.nix b/pkgs/development/python-modules/zc-buildout/default.nix
index ec2e9853cf0d..83f6ae63edc8 100644
--- a/pkgs/development/python-modules/zc-buildout/default.nix
+++ b/pkgs/development/python-modules/zc-buildout/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zc-buildout";
-  version = "5.1.1";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "buildout";
     repo = "buildout";
     tag = version;
-    hash = "sha256-Z47j0RbQXP4DjJM+Fz0FXP2DuXwqluV64uCbioWtqW4=";
+    hash = "sha256-TlSe/7DQx7PDKFGE90fBokYAF6DbZ2Z+LA9idvq+dxM=";
   };
 
   build-system = [ setuptools ];
