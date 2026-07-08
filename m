From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: 3.2.0 -> 3.3.0
Date: Wed, 08 Jul 2026 21:32:28 +0000
Message-ID: <539723.patch.714db5254f3b@nixpkgs.nixlore.dev>
In-Reply-To: <539723@nixpkgs.nixlore.dev>
References: <539723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539723/commits/714db5254f3b036d69afd171642cb4e02346e301
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 577b894661dd..dc7e0707b37d 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -26,12 +26,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "3.2.0";
-  revision = "71";
+  version = "3.3.0";
+  revision = "72";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha512-hT4U+RGqZ4OliAiLqWKkuv/OxeOpKHmFY0/ia9V7MZz1ZhogIaCLUUXXCmlfX1zhQDA1Xrw1uiwl/aeijgdq7g==";
+    hash = "sha512-Ah/+g/Pqd9HQfxjtKkZMtKoQ5u2IxmGPu6KqfSNCCW4ClQe5+l3QLAid8up436jPRwWlyeyIouANxUf02HRAug==";
   };
 
   nativeBuildInputs = [
