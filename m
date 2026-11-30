From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.microsoft-kiota-serialization-form: 1.18.0 -> 1.19.0
Date: Mon, 30 Nov 2026 18:17:43 +0000
Message-ID: <595696.patch.872d18470aae@nixpkgs.nixlore.dev>
In-Reply-To: <595696@nixpkgs.nixlore.dev>
References: <595696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595696/commits/872d18470aae40dfe69d78e12a81111f57e5d714
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../microsoft-kiota-serialization-form/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
index 98f416bb3447..c86e40cee6a7 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "microsoft-kiota-serialization-form";
-  version = "1.18.0";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
     tag = "microsoft-kiota-serialization-form-v${finalAttrs.version}";
-    hash = "sha256-r7svcJmv9amLzJQn0qb75DA2efGLAhrC6AIEH/dxy3A=";
+    hash = "sha256-6+4QSiEkf5C5qdCQZeGpFXiiI/8r5vcymLsOq3AvQOo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/serialization/form/";
