From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-pkcs11-fapi: 1.10.0 -> 1.10.1
Date: Thu, 06 Aug 2026 19:20:22 +0000
Message-ID: <549967.patch.e63acdd317c4@nixpkgs.nixlore.dev>
In-Reply-To: <549967@nixpkgs.nixlore.dev>
References: <549967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549967/commits/e63acdd317c4020cfee74001bffb9ffb952976f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-pkcs11/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
index f0ccd27b4c54..a6fdcc247e35 100644
--- a/pkgs/by-name/tp/tpm2-pkcs11/package.nix
+++ b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
@@ -46,13 +46,13 @@ let
 in
 chosenStdenv.mkDerivation (finalAttrs: {
   pname = "tpm2-pkcs11";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = "tpm2-pkcs11";
     tag = finalAttrs.version;
-    hash = "sha256-89lChdkheSEC0JKMKNXN11BqjeJgt1Hdk+QxjLPY72M=";
+    hash = "sha256-zO52OcSSlkWjrj5Wgftu8bxU3vHS8Lkli6sAiIt1tAc=";
   };
 
   # Disable Java‐based tests because of missing dependencies
