From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lark-oapi: 1.8.0 -> 1.9.0
Date: Wed, 09 Dec 2026 08:25:22 +0000
Message-ID: <599738.patch.8374406f5567@nixpkgs.nixlore.dev>
In-Reply-To: <599738@nixpkgs.nixlore.dev>
References: <599738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599738/commits/8374406f556737b9f155ec88f3cc6e0dad7ccc36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lark-oapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
index 6de92f824235..20f2f47ec78b 100644
--- a/pkgs/development/python-modules/lark-oapi/default.nix
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lark-oapi";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "larksuite";
     repo = "oapi-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A2cjYwa1HAMTXHfi6jPaASD++Ca8ozsDvYFv19gXIgw=";
+    hash = "sha256-FX4ECfBS7DIABKxmDliC+0KHhcU3QI6rpklDWVEGX20=";
   };
 
   build-system = [ setuptools ];
