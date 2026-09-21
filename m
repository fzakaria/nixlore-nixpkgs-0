From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.19.0 -> 0.21.0
Date: Mon, 21 Sep 2026 15:32:41 +0000
Message-ID: <565587.patch.7bccd3c5092b@nixpkgs.nixlore.dev>
In-Reply-To: <565587@nixpkgs.nixlore.dev>
References: <565587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565587/commits/7bccd3c5092b7fe69ca69c7d6080b51b1d5fe829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index 220767a08eed..5136ebf7a22c 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.19.0";
+  version = "0.21.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yuSvygSz04GL/YZ0Oa9ljF3bd/gkRg5TlQ+bk28rZqY=";
+    hash = "sha256-nf/hOUEKqdtAWD003ZQE8W+tGGiRjX+ZvNiqssEEeZE=";
   };
 
-  cargoHash = "sha256-5TAUugGNiBsqgb0HOGm4VKCyZDzBy/gKtPFm6kqx9n4=";
+  cargoHash = "sha256-o785a+4E0jn2DzTG5pgFGNUbyX0eZWfP1WExaghB4GU=";
 
   nativeBuildInputs = [
     installShellFiles
