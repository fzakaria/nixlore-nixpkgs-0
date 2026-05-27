From: "lords1nister1" <youubepro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vinz: pinned rev to exact commit instead of main
Date: Wed, 27 May 2026 17:11:18 +0000
Message-ID: <524929.patch.fe6a55fb7afe@nixpkgs.nixlore.dev>
In-Reply-To: <524929@nixpkgs.nixlore.dev>
References: <524929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524929/commits/fe6a55fb7afee28292607ad122a3590e7ca0ce9d
X-GitHub-Login: lords1nister1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vinz/package.nix b/pkgs/by-name/vi/vinz/package.nix
index d3de99c4237e..b1e620368bf4 100644
--- a/pkgs/by-name/vi/vinz/package.nix
+++ b/pkgs/by-name/vi/vinz/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "vinz-ux";
     repo = "VinZ";
-    rev = "main";
+    rev = "aa48ba85903bc027072aa82d1cf13a4cd4bee83c";
     hash = "sha256-CKZvxWBlMx7Ubcs5XqoIJ3+4A3N++Q0UTXDjNHnAoNU=";
   };
 
