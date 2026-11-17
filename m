From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hishel: 1.4.0 -> 2.1.0
Date: Tue, 17 Nov 2026 09:31:35 +0000
Message-ID: <589421.patch.3f4a4e3d28e2@nixpkgs.nixlore.dev>
In-Reply-To: <589421@nixpkgs.nixlore.dev>
References: <589421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589421/commits/3f4a4e3d28e2011febb85e7d3f9601eab5874c05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hishel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hishel/default.nix b/pkgs/development/python-modules/hishel/default.nix
index 89c939d964bd..c8d94be0c54a 100644
--- a/pkgs/development/python-modules/hishel/default.nix
+++ b/pkgs/development/python-modules/hishel/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hishel";
-  version = "1.4.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "karpetrosyan";
     repo = "hishel";
     tag = finalAttrs.version;
-    hash = "sha256-55hoTxa8rQB4ZPQQ7dwTk0t3juUU2QJ0bjieXj9+MM4=";
+    hash = "sha256-H3OO4ekI2eLl8b6Gx7lS5qsxD69nW9t2afAapMjcWz4=";
   };
 
   postPatch = ''
