From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] treefmt: sha256 -> hash for fetchFromBitbucket
Date: Sun, 04 Oct 2026 02:18:38 +0000
Message-ID: <570023.patch.c8374f9de7c3@nixpkgs.nixlore.dev>
In-Reply-To: <570023@nixpkgs.nixlore.dev>
References: <570023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570023/commits/c8374f9de7c33ca290b41e95a800e06121207232
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factplusplus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/factplusplus/package.nix b/pkgs/by-name/fa/factplusplus/package.nix
index 7d60792e99da..93a118680489 100644
--- a/pkgs/by-name/fa/factplusplus/package.nix
+++ b/pkgs/by-name/fa/factplusplus/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dtsarkov";
     repo = "factplusplus";
     rev = "Release-${finalAttrs.version}";
-    sha256 = "wzK1QJsNN0Q73NM+vjaE/vLuGf8J1Zu5ZPAkZNiKnME=";
+    hash = "sha256-wzK1QJsNN0Q73NM+vjaE/vLuGf8J1Zu5ZPAkZNiKnME=";
   };
 
   buildInputs = [ jdk ];
