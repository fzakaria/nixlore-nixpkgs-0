From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Remove unused import
Date: Fri, 19 Sep 2025 08:14:45 +0000
Message-ID: <444262.patch.4b5115fbdfd6@nixpkgs.nixlore.dev>
In-Reply-To: <444262@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262/commits/4b5115fbdfd6682acc4a7775f0c4a569198d2bff
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coq-lsp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
index 41fc662cc5cb..eaba021a8402 100644
--- a/pkgs/by-name/co/coq-lsp/package.nix
+++ b/pkgs/by-name/co/coq-lsp/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   coq_8_20,
   makeWrapper,
-  ocamlPackages,
 }:
 
 stdenv.mkDerivation rec {
