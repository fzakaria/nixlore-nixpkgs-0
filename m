From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theclicker: 0.2.3 -> 0.3.0
Date: Thu, 01 Jan 2026 18:55:07 +0000
Message-ID: <475988.patch.d273a50708f9@nixpkgs.nixlore.dev>
In-Reply-To: <475988@nixpkgs.nixlore.dev>
References: <475988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475988/commits/d273a50708f9f205412e2d50b3f26a8179185e57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theclicker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/theclicker/package.nix b/pkgs/by-name/th/theclicker/package.nix
index a8ab42853fc2..26b27855a9bf 100644
--- a/pkgs/by-name/th/theclicker/package.nix
+++ b/pkgs/by-name/th/theclicker/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "theclicker";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "konkitoman";
     repo = "autoclicker";
     tag = finalAttrs.version;
-    hash = "sha256-Q5Uwl2SWdat/cHRPf4GVQihn1NwlFKbkpWRFnScnvw0=";
+    hash = "sha256-KhPSsLb5lg93WOI2JAbwSsM6x0A7t4ZNq2yGYg1Sqy0=";
   };
 
-  cargoHash = "sha256-JL/X2s/SnmK88btz/MmB6t8nKqUXks07+tWXc4trfLM=";
+  cargoHash = "sha256-H0S1nP7EaNEougscmmelsY5CC7yHwXGhHGkY4vOZqho=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
