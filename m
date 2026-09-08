From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coturn: 4.17.2 -> 4.19.2
Date: Tue, 08 Sep 2026 08:18:34 +0000
Message-ID: <561186.patch.fa5392ba2a5f@nixpkgs.nixlore.dev>
In-Reply-To: <561186@nixpkgs.nixlore.dev>
References: <561186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561186/commits/fa5392ba2a5f4e03aa1dbbb837e65565d0a0220e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coturn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index d34beffc3fe2..0c81adf05a9a 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coturn";
-  version = "4.17.2";
+  version = "4.19.2";
 
   src = fetchFromGitHub {
     owner = "coturn";
     repo = "coturn";
     tag = finalAttrs.version;
-    hash = "sha256-YbAa3sRYqnREVcI//vIFedScXuvxAhKlej/MnFxgm5c=";
+    hash = "sha256-C6/E/fl86vKBySd2ne5NJAst7OZf7lLx3J7PdzqQTrs=";
   };
 
   nativeBuildInputs = [
