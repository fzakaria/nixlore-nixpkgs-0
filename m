From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rancher: 2.15.3 -> 2.16.0
Date: Wed, 25 Nov 2026 05:33:17 +0000
Message-ID: <592832.patch.c27500b73bd0@nixpkgs.nixlore.dev>
In-Reply-To: <592832@nixpkgs.nixlore.dev>
References: <592832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592832/commits/c27500b73bd0447cd8a1e33e5c9316af56cae18c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rancher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rancher/package.nix b/pkgs/by-name/ra/rancher/package.nix
index 89c6360abe9c..d3d24d05bdbf 100644
--- a/pkgs/by-name/ra/rancher/package.nix
+++ b/pkgs/by-name/ra/rancher/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "rancher";
-  version = "2.15.3";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "rancher";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2zUKwtqQJRqaWMmz3OhAq56Cf+RWC0rLzCj0IfWiSdE=";
+    hash = "sha256-FBr/Se4267tLs06deZ0MWeKf4yvzOebn+lXOCn64Evw=";
   };
 
   env.CGO_ENABLED = 0;
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     "-static"
   ];
 
-  vendorHash = "sha256-/FMgNw4L+aJlrQcXtStl1M12JBRXib5PihPEzYlY5EY=";
+  vendorHash = "sha256-DTidYR+viP/kifSPaAhE8F9ad4YCfAYI9FOaCQYNXd0=";
 
   postInstall = ''
     mv $out/bin/cli $out/bin/rancher
