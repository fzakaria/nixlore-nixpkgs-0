From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.aiohomematic-config: 2026.5.0 -> 2026.8.0
Date: Sun, 09 Aug 2026 19:04:35 +0000
Message-ID: <550874.patch.7000faf038a7@nixpkgs.nixlore.dev>
In-Reply-To: <550874@nixpkgs.nixlore.dev>
References: <550874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550874/commits/7000faf038a713c89ca261735a078b990a0cf9f3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.5.0...2026.8.0

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.8.0/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 122b437bd024..687406c07ca1 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.5.0";
+  version = "2026.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-uBIdBpjkEIPyuNxTEgTVc068K8UIVvdBXvwZ1MYh7rs=";
+    hash = "sha256-R5CtNWLzmYPoJZ2d6Uzl1/EERtZSaXmKFUh1lMoVyDs=";
   };
 
   build-system = [ setuptools ];
