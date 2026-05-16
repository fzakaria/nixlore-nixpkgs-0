From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pricehist: 1.4.14 -> 1.4.16
Date: Sat, 16 May 2026 00:37:42 +0000
Message-ID: <520668.patch.54ea0dec2b6e@nixpkgs.nixlore.dev>
In-Reply-To: <520668@nixpkgs.nixlore.dev>
References: <520668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520668/commits/54ea0dec2b6e04de6b4ec7d3e88ea654b4e2ed35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pricehist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pricehist/default.nix b/pkgs/development/python-modules/pricehist/default.nix
index 2f46f477fac9..7dff5ba772c0 100644
--- a/pkgs/development/python-modules/pricehist/default.nix
+++ b/pkgs/development/python-modules/pricehist/default.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pricehist";
-  version = "1.4.14";
+  version = "1.4.16";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "chrisberkhout";
     repo = "pricehist";
     tag = finalAttrs.version;
-    hash = "sha256-BnyoSYVjs2odnOzSpvgMF860PDkz7tPNnM0s3Fep5G0=";
+    hash = "sha256-klNelb25yfToGUHyFGxNCvCwLhgIeISW46WBWjBZPVA=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
