From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.infisicalsdk: 1.0.16 -> 1.0.17
Date: Mon, 24 Aug 2026 01:07:05 +0000
Message-ID: <555916.patch.8ceb7965a651@nixpkgs.nixlore.dev>
In-Reply-To: <555916@nixpkgs.nixlore.dev>
References: <555916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555916/commits/8ceb7965a651abce97962fb90f8195ec27557501
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/infisicalsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/infisicalsdk/default.nix b/pkgs/development/python-modules/infisicalsdk/default.nix
index cee628c1fd61..6dff77f43118 100644
--- a/pkgs/development/python-modules/infisicalsdk/default.nix
+++ b/pkgs/development/python-modules/infisicalsdk/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "infisicalsdk";
-  version = "1.0.16";
+  version = "1.0.17";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Infisical";
     repo = "python-sdk-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2bfT99ynl14CSbqIOG2SMQb3oW+uAWD+iJifdMQG8CE=";
+    hash = "sha256-P8tpcXznT8lLH8iQD4IXK4SX44KiZs280LI8+VWxlqw=";
   };
 
   # fix version in setup.py AND pyproject.toml
