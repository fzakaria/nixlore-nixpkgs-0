From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rsshub: add davinci42 as maintainer
Date: Fri, 09 Oct 2026 16:08:41 +0000
Message-ID: <572172.patch.b7abb9304cdc@nixpkgs.nixlore.dev>
In-Reply-To: <572172@nixpkgs.nixlore.dev>
References: <572172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572172/commits/b7abb9304cdc287b302c371384719d55c37ee260
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index b800d19aecf7..bf69b1c561ea 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -76,7 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://docs.rsshub.app";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ xinyangli ];
+    maintainers = with lib.maintainers; [
+      xinyangli
+      davinci42
+    ];
     mainProgram = "rsshub";
     platforms = lib.platforms.all;
   };
