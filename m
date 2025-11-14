From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valent: add baduhai as maintainer
Date: Fri, 14 Nov 2025 15:37:08 +0000
Message-ID: <461611.patch.9ba0962c381e@nixpkgs.nixlore.dev>
In-Reply-To: <461611@nixpkgs.nixlore.dev>
References: <461611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461611/commits/9ba0962c381ef85795172bd01ee57de1a84834ee
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index b7cda56c2b57..7dc5d6207e63 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -96,7 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
       cc0
       cc-by-sa-30
     ];
-    maintainers = with lib.maintainers; [ aleksana ];
+    maintainers = with lib.maintainers; [
+      aleksana
+      baduhai
+    ];
     platforms = lib.platforms.linux;
   };
 })
