From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.infisicalsdk: 1.0.17 -> 1.3.0
Date: Sun, 08 Nov 2026 10:42:38 +0000
Message-ID: <584900.patch.2ed043b3e47e@nixpkgs.nixlore.dev>
In-Reply-To: <584900@nixpkgs.nixlore.dev>
References: <584900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584900/commits/2ed043b3e47eda049257f44965fbdb54217f2c71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/infisicalsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/infisicalsdk/default.nix b/pkgs/development/python-modules/infisicalsdk/default.nix
index af7591e6f173..f2878ba90a84 100644
--- a/pkgs/development/python-modules/infisicalsdk/default.nix
+++ b/pkgs/development/python-modules/infisicalsdk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "infisicalsdk";
-  version = "1.0.17";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Infisical";
     repo = "python-sdk-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P8tpcXznT8lLH8iQD4IXK4SX44KiZs280LI8+VWxlqw=";
+    hash = "sha256-Qj1Dpuqmv9utv9Ht6m1Pk0E0hYw1DPMW8/rk8VTnGR4=";
   };
 
   # fix version in setup.py AND pyproject.toml
