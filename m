From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karma: 0.115 -> 0.125
Date: Mon, 02 Mar 2026 14:33:59 +0000
Message-ID: <495857.patch.efc912e9d9d6@nixpkgs.nixlore.dev>
In-Reply-To: <495857@nixpkgs.nixlore.dev>
References: <495857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495857/commits/efc912e9d9d6a11aee8ac492e37f2ba44b06e4e5
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karma/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/karma/package.nix b/pkgs/by-name/ka/karma/package.nix
index b877aa8249d4..79e2c73642ab 100644
--- a/pkgs/by-name/ka/karma/package.nix
+++ b/pkgs/by-name/ka/karma/package.nix
@@ -10,20 +10,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "karma";
-  version = "0.115";
+  version = "0.125";
 
   src = fetchFromGitHub {
     owner = "prymitive";
     repo = "karma";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SW/nmJcSk/LmoKLuD5stsSaRGaJctl6hVSODNCT9i64=";
+    hash = "sha256-/Iv7/CUwY/RlunXOd9H5xu4AzL/iXUEu+extyqinJ7M=";
   };
 
-  vendorHash = "sha256-Y55AaB8KRV+Tq/Trg1BOOwziyt+yJ2b3iVYA6bDebQY=";
+  vendorHash = "sha256-O+f8drIs+XOvLo8ifB/SHkBBxj0KPg2H1MAcCyJvLe4=";
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/ui";
-    hash = "sha256-/L+eU0xwaopL2im9epiZiZ23dUqJ+3OwhWw/rIZC6hI=";
+    hash = "sha256-wcQ6QWoRm+aQRf1L7xkmQIbYnfN+Fr/D0LeRlEK5nbE=";
   };
 
   npmRoot = "ui";
@@ -65,6 +65,9 @@ buildGoModule (finalAttrs: {
     mainProgram = "karma";
     homepage = "https://karma-dashboard.io/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nukaduka ];
+    maintainers = with lib.maintainers; [
+      nukaduka
+      kraftnix
+    ];
   };
 })
