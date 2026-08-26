From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tolk: 0-unstable-2025-07-14 -> nightly-unstable-2026-06-30
Date: Wed, 26 Aug 2026 06:41:09 +0000
Message-ID: <556642.patch.9c97ffbaf14f@nixpkgs.nixlore.dev>
In-Reply-To: <556642@nixpkgs.nixlore.dev>
References: <556642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556642/commits/9c97ffbaf14fee3f243a077a4088384ba2e0997e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index f3e28bf47d1a..11c83cf88425 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3181,10 +3181,10 @@
   };
 
   tolk = {
-    version = "0-unstable-2025-07-14";
+    version = "nightly-unstable-2026-06-30";
     url = "github:ton-blockchain/ton-language-server";
-    rev = "e90dbb89f8ec8fbf8a16b61a31d6cc19a840de4f";
-    hash = "sha256-EeCp7i8ao+KCm8OAx4ALCDg7Nj0GAZbcC1ecyw76qZQ=";
+    rev = "342d87c26b5fab1e300015bf2831cafa59fda457";
+    hash = "sha256-XmGahz5ezNIAaZTec0apAorXGveWKHvbm2fNkDRrwSw=";
     location = "server/src/languages/tolk/tree-sitter-tolk";
     meta.license = lib.licenses.mit;
   };
