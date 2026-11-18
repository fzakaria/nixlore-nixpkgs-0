From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mousam: 2.0.2 -> 3.1.0
Date: Wed, 18 Nov 2026 08:31:58 +0000
Message-ID: <589814.patch.cbc7a8a1c4f0@nixpkgs.nixlore.dev>
In-Reply-To: <589814@nixpkgs.nixlore.dev>
References: <589814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589814/commits/cbc7a8a1c4f076b270fbe1d94d4b2432b5f3ebf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mousam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mousam/package.nix b/pkgs/by-name/mo/mousam/package.nix
index 95be139e716b..2176623aa465 100644
--- a/pkgs/by-name/mo/mousam/package.nix
+++ b/pkgs/by-name/mo/mousam/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mousam";
-  version = "2.0.2";
+  version = "3.1.0";
   # built with meson, not a python format
   pyproject = false;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "amit9838";
     repo = "mousam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3x4bi3P8zw+A+MUaBd4ByESrzCEP21Qa9CLaUYGARew=";
+    hash = "sha256-KGpkEjeTYmmT61Ai9GkHpmWXjD1IKN7c224dZWG8j2k=";
   };
 
   nativeBuildInputs = [
