From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/co/coq-lsp/package.nix
Date: Fri, 19 Sep 2025 08:14:47 +0000
Message-ID: <444262.patch.a62bcd20d856@nixpkgs.nixlore.dev>
In-Reply-To: <444262@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262/commits/a62bcd20d856660a27fa5ffb1d436b8602dd19f8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/co/coq-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
index df342dd10c6d..a8455b2bc39b 100644
--- a/pkgs/by-name/co/coq-lsp/package.nix
+++ b/pkgs/by-name/co/coq-lsp/package.nix
@@ -70,4 +70,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
     mainProgram = "coq-lsp";
   };
-}
+})
