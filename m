From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yffi: 0.27.4 -> 0.28.2
Date: Thu, 17 Sep 2026 09:41:04 +0000
Message-ID: <564156.patch.b6a97f338fa6@nixpkgs.nixlore.dev>
In-Reply-To: <564156@nixpkgs.nixlore.dev>
References: <564156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564156/commits/b6a97f338fa650689fd6787753251f7455df004e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yf/yffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yf/yffi/package.nix b/pkgs/by-name/yf/yffi/package.nix
index abc1d4ca3c03..ff6f52d08b21 100644
--- a/pkgs/by-name/yf/yffi/package.nix
+++ b/pkgs/by-name/yf/yffi/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yffi";
-  version = "0.27.4";
+  version = "0.28.2";
 
   src = fetchFromGitHub {
     owner = "y-crdt";
     repo = "y-crdt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lW6IvPyOsAOZlopLWTxqtHvuCRjGtmdYedmnyFVdQqk=";
+    hash = "sha256-Wp89aYz3H49QYY+QzPpn9kgr5UlUWzJ/aNENulqAD3U=";
   };
 
-  cargoHash = "sha256-r9wT9PIsAaRp2kHvwYB0vJIAKnsVmoqkQrdmoyKtZcs=";
+  cargoHash = "sha256-e7fyndFeQSybIRA1FQaRCG2wRTn4AGimVybyj1ZBZrI=";
 
   buildAndTestSubdir = "yffi";
 
