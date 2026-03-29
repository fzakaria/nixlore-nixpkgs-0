From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dl-librescore: add yiyu as maintainer
Date: Sun, 29 Mar 2026 04:09:54 +0000
Message-ID: <504590.patch.20df95ea5f21@nixpkgs.nixlore.dev>
In-Reply-To: <504590@nixpkgs.nixlore.dev>
References: <504590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504590/commits/20df95ea5f219bfaa6c8d6454ec37b564fe6e9f0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-librescore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index 56783826a036..929e9f5d0f0e 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -56,6 +56,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/LibreScore/dl-librescore";
     license = lib.licenses.mit;
     mainProgram = "dl-librescore";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yiyu ];
   };
 })
