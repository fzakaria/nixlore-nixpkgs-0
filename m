From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosendspin: 4.4.0 -> 5.3.0
Date: Sat, 23 May 2026 18:25:24 +0000
Message-ID: <523435.patch.5213d755751e@nixpkgs.nixlore.dev>
In-Reply-To: <523435@nixpkgs.nixlore.dev>
References: <523435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523435/commits/5213d755751eac77691b1f1d28c96c0b0940662a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/aiosendspin/compare/4.4.0...5.3.0

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/5.3.0
---
 pkgs/development/python-modules/aiosendspin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index c56e51a03d3f..e5d2f912b751 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "4.4.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-7edFCGNbECW5rrTbF7vJ4lJUc2IrQZD9VTR3IxJRP08=";
+    hash = "sha256-bPkmLPneeu1+9+131OrgLPt3RV6HfVdbIIxtSXgbSaE=";
   };
 
   # https://github.com/Sendspin/aiosendspin/blob/4.4.0/pyproject.toml#L7
