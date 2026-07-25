From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.grumphp: 2.22.0 -> 2.24.0
Date: Sat, 25 Jul 2026 13:58:29 +0000
Message-ID: <545615.patch.4947f475f6e3@nixpkgs.nixlore.dev>
In-Reply-To: <545615@nixpkgs.nixlore.dev>
References: <545615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545615/commits/4947f475f6e396b30a5e3f0858cbebcb64a449c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/grumphp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
index c5f623868222..755ac9f54972 100644
--- a/pkgs/development/php-packages/grumphp/default.nix
+++ b/pkgs/development/php-packages/grumphp/default.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "grumphp";
-  version = "2.22.0";
+  version = "2.24.0";
 
   src = fetchFromGitHub {
     owner = "phpro";
     repo = "grumphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qcgz6RWq5kzh0Vopkz3Gr1cU4lo/VNM6yAGQq4v34NY=";
+    hash = "sha256-byRILd1ULUAtDZXXF0hxR6bISRdA84vfCSk5Gz6vSMM=";
   };
 
-  vendorHash = "sha256-g6iKl+o0kzvjuxE4lJP783ey+pNH2CZCKBLAKPxjb+Y=";
+  vendorHash = "sha256-FmLCtgWkWJMKtSUClxQQpjryZPHa3+Vx4gfAi+Vdsps=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
