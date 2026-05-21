From: "beeelias" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] antigravity-cli: fix nixfmt spacing in sourceProvenance
Date: Thu, 21 May 2026 23:55:18 +0000
Message-ID: <522841.patch.9830883af430@nixpkgs.nixlore.dev>
In-Reply-To: <522841@nixpkgs.nixlore.dev>
References: <522841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522841/commits/9830883af430161e8460e6e56c5c933748cf42b0
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index d25284348e1c..8150f7dfeb20 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation {
       "x86_64-darwin"
       "x86_64-linux"
     ];
-    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
