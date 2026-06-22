From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] source-highlight: add yiyu as maintainer
Date: Mon, 22 Jun 2026 21:09:42 +0000
Message-ID: <534382.patch.3d5c31136c26@nixpkgs.nixlore.dev>
In-Reply-To: <534382@nixpkgs.nixlore.dev>
References: <534382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534382/commits/3d5c31136c261b7bc9e90370b315866c98e40f09
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-highlight/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/source-highlight/package.nix b/pkgs/by-name/so/source-highlight/package.nix
index f04a9a63f5f3..088e577bd745 100644
--- a/pkgs/by-name/so/source-highlight/package.nix
+++ b/pkgs/by-name/so/source-highlight/package.nix
@@ -103,7 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/src-highlite/";
     license = lib.licenses.gpl3Plus;
     mainProgram = "source-highlight";
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+      yiyu
+    ];
     platforms = lib.platforms.all;
   };
 })
