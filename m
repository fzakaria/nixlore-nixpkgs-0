From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] arpoison: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:02 +0000
Message-ID: <516135.patch.7721d5b4add9@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/7721d5b4add953e735d2267fcb9118d3ee336de6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpoison/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arpoison/package.nix b/pkgs/by-name/ar/arpoison/package.nix
index c75964942e7b..a463cb71e046 100644
--- a/pkgs/by-name/ar/arpoison/package.nix
+++ b/pkgs/by-name/ar/arpoison/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0krhszx3s0qwfg4rma5a51ak71nnd9xfs2ibggc3hwiz506s2x37";
   };
 
-  postPatch = "substituteInPlace Makefile --replace gcc cc";
+  postPatch = "substituteInPlace Makefile --replace-fail gcc cc";
 
   installPhase = ''
     mkdir -p $out/bin $out/share/man/man8
