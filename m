From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: sha256 -> hash for fetchFromBitbucket
Date: Tue, 13 Oct 2026 00:55:24 +0000
Message-ID: <573427.patch.a5c85ffd9529@nixpkgs.nixlore.dev>
In-Reply-To: <573427@nixpkgs.nixlore.dev>
References: <573427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573427/commits/a5c85ffd952947b694e8397a9a87d4cc9ed60a05
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: nixos/nixpkgs#325892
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
