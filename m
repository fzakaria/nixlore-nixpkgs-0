From: "yortug" <29676223+yortug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removing leo's builder key because it causes failure due to not having signed the v0.3 release
Date: Wed, 18 Feb 2026 14:37:29 +0000
Message-ID: <491785.patch.51884a51310f@nixpkgs.nixlore.dev>
In-Reply-To: <491785@nixpkgs.nixlore.dev>
References: <491785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491785/commits/51884a51310faa464ab32a158673aec5db1f34ca
X-GitHub-Login: yortug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bitcoin-knots-bip110/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/blockchains/bitcoin-knots-bip110/default.nix b/pkgs/applications/blockchains/bitcoin-knots-bip110/default.nix
index 5d3573a88d0a..df4886aaa177 100644
--- a/pkgs/applications/blockchains/bitcoin-knots-bip110/default.nix
+++ b/pkgs/applications/blockchains/bitcoin-knots-bip110/default.nix
@@ -32,7 +32,6 @@
   # The list can be found at https://github.com/bitcoinknots/guix.sigs/tree/knots/builder-keys
   builderKeys ? [
     "1A3E761F19D2CC7785C5502EA291A2C45D0C504A" # luke-jr.gpg
-    "DAED928C727D3E613EC46635F5073C4F4882FFFC" # leo-haf.gpg
   ],
 }:
 
