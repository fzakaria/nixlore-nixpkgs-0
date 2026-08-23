From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] precious: 0.11.0 -> 1.0.0
Date: Sun, 23 Aug 2026 06:05:39 +0000
Message-ID: <555636.patch.992d52ac4b9f@nixpkgs.nixlore.dev>
In-Reply-To: <555636@nixpkgs.nixlore.dev>
References: <555636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555636/commits/992d52ac4b9f0fcfe88648132543456cfb34fab6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/precious/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/precious/package.nix b/pkgs/by-name/pr/precious/package.nix
index fb92b69b50a5..69d49aaa6f95 100644
--- a/pkgs/by-name/pr/precious/package.nix
+++ b/pkgs/by-name/pr/precious/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "precious";
-  version = "0.11.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "houseabsolute";
     repo = "precious";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3pZ1OA1VxM1aMP1kyMzN7vlqvEQmo6kw0JBusmt8vwE=";
+    hash = "sha256-tMCTm3dMxkwtRspg2rkU/SJ7qYZHgQD7RCBhT8GsSEU=";
   };
 
-  cargoHash = "sha256-tOkd++KxroZyFMSf9abYKiz/OTlAEyB3Wn1BzQPrX2k=";
+  cargoHash = "sha256-GUl6BCtYpZCMrMFWVzcLvHmoY+1R6j/iGtBqIJaceas=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
