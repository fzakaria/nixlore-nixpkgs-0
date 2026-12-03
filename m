From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gelly: 1.14.0 -> 2.1.0
Date: Thu, 03 Dec 2026 16:08:35 +0000
Message-ID: <597100.patch.066c70bfcdc2@nixpkgs.nixlore.dev>
In-Reply-To: <597100@nixpkgs.nixlore.dev>
References: <597100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597100/commits/066c70bfcdc29af6147db6ea1e960e2b1e05b007
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 036a43a55f86c806871c69d2707d9f6e31036841)
---
 pkgs/by-name/ge/gelly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
index a14f7454ff44..509d5c18c4f1 100644
--- a/pkgs/by-name/ge/gelly/package.nix
+++ b/pkgs/by-name/ge/gelly/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gelly";
-  version = "1.14.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "Fingel";
     repo = "gelly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yzZ8rHm7NHvleLs63b9BKST1VrLDOL3nfmjdNAHjLMo=";
+    hash = "sha256-5Ll050YjLhAlyI3PWWcsfwFGu/sVUBuAlKTQtjnuNNI=";
   };
 
-  cargoHash = "sha256-wUEya5nNFtEt4yQ9oS9fbgtUoIFwdCXIUZ7Rf7uZBTU=";
+  cargoHash = "sha256-RriOMEaidIIY61ORys2/AQh4Nx+ri6VpQqBTEHAPpqw=";
 
   nativeBuildInputs = [
     pkg-config
