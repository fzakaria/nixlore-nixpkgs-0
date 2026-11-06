From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywikibot: 11.9.0 -> 11.10.0
Date: Fri, 06 Nov 2026 09:03:42 +0000
Message-ID: <583933.patch.6512b4ff7e08@nixpkgs.nixlore.dev>
In-Reply-To: <583933@nixpkgs.nixlore.dev>
References: <583933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583933/commits/6512b4ff7e0899d1824791354d5d8259cf4e3729
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywikibot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywikibot/default.nix b/pkgs/development/python-modules/pywikibot/default.nix
index 384e3983b081..a6dd570d4bc3 100644
--- a/pkgs/development/python-modules/pywikibot/default.nix
+++ b/pkgs/development/python-modules/pywikibot/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywikibot";
-  version = "11.9.0";
+  version = "11.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WO1Dxg5n54HMnJ1Q2dl5tOc2GTGJiFdSKI7WLvbUwBw=";
+    hash = "sha256-Xndib+3fVwAG8s7QFbgd/gjOpxTYSBixarAygbRd7Bs=";
   };
 
   build-system = [ setuptools ];
