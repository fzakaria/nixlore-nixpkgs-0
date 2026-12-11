From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-api4: 5.49.0 -> 5.50.0
Date: Fri, 11 Dec 2026 08:02:41 +0000
Message-ID: <600670.patch.65f6b687f926@nixpkgs.nixlore.dev>
In-Reply-To: <600670@nixpkgs.nixlore.dev>
References: <600670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600670/commits/65f6b687f926c02429f223dfd09984c51f66e114
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linode/linode_api4-python/compare/v5.49.0...v5.50.0

Changelog: https://github.com/linode/linode_api4-python/releases/tag/v5.50.0
---
 pkgs/development/python-modules/linode-api4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-api4/default.nix b/pkgs/development/python-modules/linode-api4/default.nix
index 62e3166bc5e7..3ee34359e1f8 100644
--- a/pkgs/development/python-modules/linode-api4/default.nix
+++ b/pkgs/development/python-modules/linode-api4/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linode-api4";
-  version = "5.49.0";
+  version = "5.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "linode";
     repo = "linode_api4-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VQ8G9ouuvrGR3CqjuA84xjo80f8k84a/LsXPDoi4V6M=";
+    hash = "sha256-PjOShJd7A1Sw/Du/g1ApO8RUgbK3mCO0BfkDGhMvcKk=";
   };
 
   build-system = [ setuptools ];
