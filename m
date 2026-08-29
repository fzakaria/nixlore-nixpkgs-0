From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fermyon-spin: 4.0.2 -> 4.1.0
Date: Sat, 29 Aug 2026 03:19:25 +0000
Message-ID: <557593.patch.ad4cab6c5134@nixpkgs.nixlore.dev>
In-Reply-To: <557593@nixpkgs.nixlore.dev>
References: <557593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557593/commits/ad4cab6c5134c657f76db19184cfb72ede82335c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 83735f7ba65b..a25727e1f5ac 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -19,16 +19,16 @@ let
     .${system} or (throw "Unsupported system: ${system}");
 
   packageHashes = {
-    x86_64-linux = "sha256-eVI8/JNCTVVbNJPH6gfg+0guH9mXLymoO+oLp9dkvwA=";
-    aarch64-linux = "sha256-84ESEqr07JxqcxxRWrUFKmS+Uvws3RsVtC9EgXqCqdw=";
-    aarch64-darwin = "sha256-0WpDjZJhw/jB55G5IUdgvwOaYlqRCY5itk5sVjogYn4=";
+    x86_64-linux = "sha256-ruuJL5TPhh9TAlRvqgvaqCzEvjBTliEpl0am3AEfO1o=";
+    aarch64-linux = "sha256-slGinVD6XiOskkl9DdmVzmlPecQgxQG0vuE3I3nD/Sk=";
+    aarch64-darwin = "sha256-BNm1MxrNM6BlggsaDUl6nRhhHMU9LojZYtYKoLkNFV0=";
   };
 
   packageHash = packageHashes.${system} or (throw "Unsupported system: ${system}");
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fermyon-spin";
-  version = "4.0.2";
+  version = "4.1.0";
 
   # Use fetchurl rather than fetchzip as these tarballs are built by the project
   # and not by GitHub (and thus are stable) - this simplifies the update script
