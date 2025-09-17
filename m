From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immersed: Remove haruki7049 from meta.maintainers
Date: Wed, 17 Sep 2025 04:20:53 +0000
Message-ID: <443651.patch.64a14b0cfb6d@nixpkgs.nixlore.dev>
In-Reply-To: <443651@nixpkgs.nixlore.dev>
References: <443651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443651/commits/64a14b0cfb6d4369ffa4ffca1929f6b5e0e3797f
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
index 491d6fae9d62..21c27be50905 100644
--- a/pkgs/by-name/im/immersed/package.nix
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -31,10 +31,7 @@ let
     description = "VR coworking platform";
     homepage = "https://immersed.com";
     license = licenses.unfree;
-    maintainers = with maintainers; [
-      haruki7049
-      pandapip1
-    ];
+    maintainers = with maintainers; [ pandapip1 ];
     platforms = builtins.attrNames sources;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
