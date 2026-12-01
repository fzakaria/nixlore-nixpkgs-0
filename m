From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/87] datadog-pup: 2.5.2 -> 2.7.3
Date: Tue, 01 Dec 2026 15:28:34 +0000
Message-ID: <596149.patch.9a77697fcc66@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/9a77697fcc661fb368f16651ada7d6820a233cad
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index d677c336157a..c9e1ea723b5b 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "2.5.2";
+  version = "2.7.3";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZUmxodD1he2KwGqHgP6uKFsrSjVfS/8VVNsPk6V3HQQ=";
+    hash = "sha256-ZM3z9pWpbLewqrBdWCp4+myailrJf4NOo7QT4hGHH9Y=";
   };
 
-  cargoHash = "sha256-/pJH+ECuPB10oW0ugWK0W9Zws+0FGIbyIA/SrVEHF/A=";
+  cargoHash = "sha256-VYYkwZ4bOoSUWr7XFFpc/485VUuNg4ABtr1te5bWiNA=";
 
   postPatch = ''
     # Set SSL_CERT_FILE again after clearing the environment in this test, otherwise it fails
