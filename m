From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hqplayer-desktop: add yiyu as maintainer
Date: Sun, 16 Aug 2026 02:09:35 +0000
Message-ID: <553185.patch.90ba7acb0c8e@nixpkgs.nixlore.dev>
In-Reply-To: <553185@nixpkgs.nixlore.dev>
References: <553185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553185/commits/90ba7acb0c8e0f7b2e1c55fac6fd8f449086112b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hq/hqplayer-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hq/hqplayer-desktop/package.nix b/pkgs/by-name/hq/hqplayer-desktop/package.nix
index c4166008e69e..022850cb0e48 100644
--- a/pkgs/by-name/hq/hqplayer-desktop/package.nix
+++ b/pkgs/by-name/hq/hqplayer-desktop/package.nix
@@ -123,6 +123,9 @@ stdenv.mkDerivation {
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = builtins.attrNames srcs;
-    maintainers = with lib.maintainers; [ lovesegfault ];
+    maintainers = with lib.maintainers; [
+      lovesegfault
+      yiyu
+    ];
   };
 }
