From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weblate-schemas: 2026.4 -> 2026.6
Date: Sun, 10 May 2026 02:43:40 +0000
Message-ID: <518559.patch.07a5b438d441@nixpkgs.nixlore.dev>
In-Reply-To: <518559@nixpkgs.nixlore.dev>
References: <518559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518559/commits/07a5b438d441f9013ab9830b1fb33dfd68d4d2ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weblate-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index 5de6969fd76b..f872e05885a8 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weblate-schemas";
-  version = "2026.4";
+  version = "2026.6";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "weblate_schemas";
     tag = finalAttrs.version;
-    hash = "sha256-OPuhRsUmVte54UPNna76N5Kbg1Tl7p8OdKbE6VHWcvg=";
+    hash = "sha256-sPc3j2sbvVnML1i+JyVEuzMA7R863kDHpvj553VSJzA=";
   };
 
   build-system = [ setuptools ];
