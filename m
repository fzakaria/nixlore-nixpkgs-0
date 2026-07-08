From: "Richard Schwab" <gitrichardschwab-7a2qxq42kj@central-intelligence.agency>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.4.4 -> 0.4.8
Date: Wed, 08 Jul 2026 18:26:09 +0000
Message-ID: <539683.patch.c0d359c65079@nixpkgs.nixlore.dev>
In-Reply-To: <539683@nixpkgs.nixlore.dev>
References: <539683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539683/commits/c0d359c65079975421eca49c46248faa35a5a5fa
X-GitHub-Login: Nothing4You
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/j178/prek/releases/tag/v0.4.8

Fixes #539598
---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 7d791d9cd57e..c662d525f49c 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.4.4";
+  version = "0.4.8";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PAEmRQ5Vro83fkegOWsdY59U7WAQxBPSEalzxZV6K4o=";
+    hash = "sha256-tqxc/lHVIWNbCdYsz5H4mXQyT/qcBQczNbgYmhPymnM=";
   };
 
-  cargoHash = "sha256-EmlR6Lmt5XR0uS/y3FqY5yGNeVBSdtLtEGH9jZLcP2o=";
+  cargoHash = "sha256-SeMiBr4M7wcxJvy1rHgK1PDdCIXMiqSHJgLe3Az1A8M=";
 
   nativeBuildInputs = [
     installShellFiles
