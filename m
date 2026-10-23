From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipdeptree: 4.2.8 -> 4.2.9
Date: Fri, 23 Oct 2026 01:37:52 +0000
Message-ID: <577611.patch.c42ba6308b64@nixpkgs.nixlore.dev>
In-Reply-To: <577611@nixpkgs.nixlore.dev>
References: <577611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577611/commits/c42ba6308b640791fb73050bc8ec9d54af5df534
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tox-dev/pipdeptree/blob/refs/tags/4.2.9/docs/changelog.rst
---
 pkgs/development/python-modules/pipdeptree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 3162503ae58d..696a288291ab 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -19,19 +19,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
-  version = "4.2.8";
+  version = "4.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = finalAttrs.version;
-    hash = "sha256-dGldvDMJr0NPzzChpe+BRgHsqokavyCTTYCoaW45ZlQ=";
+    hash = "sha256-PHuwLe0ITPWaA06SYC7tZ1jcbPEMCIMCfAEUWsET5Fc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-zVul1ZQisqSamgk/C8gu9WD73MU6czpcD9T6fuHXuYI=";
+    hash = "sha256-5EqZBM+Gv47cCrwbl6oPNgP43zNcsvrtRnEVFu/WbRk=";
   };
 
   postPatch = ''
