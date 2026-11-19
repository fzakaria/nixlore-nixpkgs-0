From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghalint: 1.5.6 -> 1.6.0
Date: Thu, 19 Nov 2026 02:19:08 +0000
Message-ID: <590201.patch.b00d80354081@nixpkgs.nixlore.dev>
In-Reply-To: <590201@nixpkgs.nixlore.dev>
References: <590201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590201/commits/b00d80354081880549b226ead2b23367408e25cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghalint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghalint/package.nix b/pkgs/by-name/gh/ghalint/package.nix
index 82bbefe9a324..7822c545e560 100644
--- a/pkgs/by-name/gh/ghalint/package.nix
+++ b/pkgs/by-name/gh/ghalint/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghalint";
-  version = "1.5.6";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "ghalint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u85vX9lg5JKUvRjFloE4KZUm/qs8RmjoY/hybtJk/kc=";
+    hash = "sha256-GemBHLK0vIL64Ea670/bZwHBd3WSfq/FxpQY0hf0Ea0=";
   };
 
-  vendorHash = "sha256-n++Rq79KHyRVhIXIdN9IOADTGEG73Wl2SUq/YEo++WM=";
+  vendorHash = "sha256-RB8Ke1f+TxJaXmeUZfRxs9QiIvxEOh2DdeUckXlNdxM=";
 
   subPackages = [ "cmd/ghalint" ];
 
