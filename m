From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-viewer: 1.9.0 -> 1.10.0
Date: Fri, 09 Oct 2026 01:46:17 +0000
Message-ID: <571948.patch.c971bee5d40f@nixpkgs.nixlore.dev>
In-Reply-To: <571948@nixpkgs.nixlore.dev>
References: <571948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571948/commits/c971bee5d40f3a0e6ccea747e3a04f810f42ecf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 5f87467090d3..9ae4975a6a1f 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-viewer";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-viewer";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-+BpwyavhFTCSS2AC/vgfkx9FqNBaVjS3+fqE28auUIw=";
+    hash = "sha256-k81AVE8KP6bRu4NBtFFmNELiM74bIAbOmAkAIHvfPyM=";
   };
 
-  cargoHash = "sha256-vPUhFkDFIEJ+uHmCcc54jQVzks3orQdu2JUPEfIimOw=";
+  cargoHash = "sha256-KQUfeVp8I20ie8Nl4izWlSLN26AJEbsgWSDITxAOxLg=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
