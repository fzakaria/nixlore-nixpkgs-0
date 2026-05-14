From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fyta-cli: 0.7.2 -> 0.7.3
Date: Thu, 14 May 2026 23:17:52 +0000
Message-ID: <520254.patch.25b8a88ced72@nixpkgs.nixlore.dev>
In-Reply-To: <520254@nixpkgs.nixlore.dev>
References: <520254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520254/commits/25b8a88ced726e9a60b2113c0c02d03fc2828648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dontinelli/fyta_cli/compare/v0.7.2...v0.7.3

Changelog: https://github.com/dontinelli/fyta_cli/releases/tag/v0.7.3
---
 pkgs/development/python-modules/fyta-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fyta-cli/default.nix b/pkgs/development/python-modules/fyta-cli/default.nix
index 4c2d82655349..cb61944d2bf5 100644
--- a/pkgs/development/python-modules/fyta-cli/default.nix
+++ b/pkgs/development/python-modules/fyta-cli/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fyta-cli";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dontinelli";
     repo = "fyta_cli";
     tag = "v${version}";
-    hash = "sha256-YYH15ZuRZirSFC7No1goY/afk2BGtCCykcZAnCDdq7U=";
+    hash = "sha256-+gPPECRMhhx7H+K3//PRH3ALyY2k6eQ/o9qAVHyyoes=";
   };
 
   build-system = [ hatchling ];
