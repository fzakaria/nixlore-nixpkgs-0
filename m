From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261204 -> 1.1.2.20261206
Date: Mon, 07 Dec 2026 08:31:36 +0000
Message-ID: <598655.patch.922dd79a37b1@nixpkgs.nixlore.dev>
In-Reply-To: <598655@nixpkgs.nixlore.dev>
References: <598655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598655/commits/922dd79a37b16e9bc38a404f61e246f4bbc705ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 0ce3fb878d51..d2e07cf57653 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261204";
+  version = "1.1.2.20261206";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-7X/z5q0o+dIMD7eIrf2HF2TbSXP4lpSI6LCbC0tZmCA=";
+    hash = "sha256-HnvgXpJ3KadIafwxjGHRFkfyXEl8skFZ0CB0XE/q390=";
   };
 
   postPatch = ''
