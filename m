From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] publii: 0.47.3 -> 0.47.9
Date: Mon, 29 Dec 2025 15:25:38 +0000
Message-ID: <475071.patch.2b7306db3e61@nixpkgs.nixlore.dev>
In-Reply-To: <475071@nixpkgs.nixlore.dev>
References: <475071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475071/commits/2b7306db3e61f9e435e9b46bd653b035b2d6797e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index 7207b24a235e..6ab1fd50b72f 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "publii";
-  version = "0.47.3";
+  version = "0.47.9";
 
   src = fetchurl {
     url = "https://getpublii.com/download/Publii-${finalAttrs.version}.deb";
-    hash = "sha256-1LzjnN0gmzE4JJdgTOUQ3n/BATg+B5Lfi0yR94TU+XE=";
+    hash = "sha256-bYlmnA8F3vGY1wGwUn/Ziv9v8KgmQ3WwUbvy4f1NaFI=";
   };
 
   dontConfigure = true;
