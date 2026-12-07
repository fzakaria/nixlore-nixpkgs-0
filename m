From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.e3dc-ess-modbus: 0.2.0 -> 0.3.0
Date: Mon, 07 Dec 2026 23:08:24 +0000
Message-ID: <598995.patch.86814f9e3d83@nixpkgs.nixlore.dev>
In-Reply-To: <598995@nixpkgs.nixlore.dev>
References: <598995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598995/commits/86814f9e3d831aa1673e2a3fbb08800f7eeeb2a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e3dc-ess-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
index f549e7a16ddf..cc87f1cf9590 100644
--- a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
+++ b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e3dc-ess-modbus";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AlCalzone";
     repo = "e3dc-ess-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-xlU7+XMnVQnulVUST3ZaZX/nCjGXMouv1DKVpZVYXgc=";
+    hash = "sha256-ORmS9bx4L1hG8vyu+UhiFBZW+YKkbJsR97LY1L0q28s=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
