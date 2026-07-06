From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpointerbarrier: 25.08 -> 26.06
Date: Mon, 06 Jul 2026 17:34:18 +0000
Message-ID: <539020.patch.e2d28af02f61@nixpkgs.nixlore.dev>
In-Reply-To: <539020@nixpkgs.nixlore.dev>
References: <539020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539020/commits/e2d28af02f613f99c92de76894c61c98a2d17377
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpointerbarrier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpointerbarrier/package.nix b/pkgs/by-name/xp/xpointerbarrier/package.nix
index 7266a42651b1..260288f14e4b 100644
--- a/pkgs/by-name/xp/xpointerbarrier/package.nix
+++ b/pkgs/by-name/xp/xpointerbarrier/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpointerbarrier";
-  version = "25.08";
+  version = "26.06";
 
   src = fetchurl {
     url = "https://www.uninformativ.de/git/xpointerbarrier/archives/xpointerbarrier-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-63IYvTBrxT6WJwL5Ai9vFFro2j8IvUXvMy3IArYqbDw=";
+    hash = "sha256-brl0zSduae31eedWF/eUg4+AqOO2sQYet1cB5dYCqXw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
