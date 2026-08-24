From: =?utf-8?q?Annt=C3=B3in_Wilkinson?= <anntoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 5.7.0 -> 5.7.1
Date: Mon, 24 Aug 2026 20:13:17 +0000
Message-ID: <556187.patch.46ca85c04db7@nixpkgs.nixlore.dev>
In-Reply-To: <556187@nixpkgs.nixlore.dev>
References: <556187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556187/commits/46ca85c04db71d5e2baa2f50872e0c0c07a05e71
X-GitHub-Login: Anntoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/houmain/keymapper/releases/tag/5.7.1

Assisted-by: Hermes:glm-5.2 [gh] [nix-build]
---
 pkgs/by-name/ke/keymapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
index c036305e036d..e7bb9ebf2478 100644
--- a/pkgs/by-name/ke/keymapper/package.nix
+++ b/pkgs/by-name/ke/keymapper/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "5.7.0";
+  version = "5.7.1";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     tag = finalAttrs.version;
-    hash = "sha256-w6QZlpONbJRY0PxbL1FyDMqG/y5DA7SzDbwobvpGB7o=";
+    hash = "sha256-rHbhtcXRirpB2OL5Fh0wi3cjZ9IoyxzqrBNFsztorUo=";
   };
 
   # all the following must be in nativeBuildInputs
