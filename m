From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texturepacker: 8.2.0 -> 9.0.0
Date: Wed, 02 Sep 2026 01:24:01 +0000
Message-ID: <558966.patch.1bfd0b9b9c79@nixpkgs.nixlore.dev>
In-Reply-To: <558966@nixpkgs.nixlore.dev>
References: <558966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558966/commits/1bfd0b9b9c79c5e1b6bb7477af0b13ac9bcc3315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texturepacker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/texturepacker/package.nix b/pkgs/by-name/te/texturepacker/package.nix
index f2759bf502ba..882f7a7ccc75 100644
--- a/pkgs/by-name/te/texturepacker/package.nix
+++ b/pkgs/by-name/te/texturepacker/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texturepacker";
-  version = "8.2.0";
+  version = "9.0.0";
 
   src = fetchurl {
     url = "https://www.codeandweb.com/download/texturepacker/${finalAttrs.version}/TexturePacker-${finalAttrs.version}.deb";
-    hash = "sha256-Nj07U2FK12mx6YK/zAO+GPVxNKNNOFkHMeFI+E9dtdY=";
+    hash = "sha256-PMzRYfRflI9E1fDtLuTNNm2lgeDmi9VzFTYIK7WxjKU=";
   };
 
   nativeBuildInputs = [
