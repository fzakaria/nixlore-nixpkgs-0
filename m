From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/by-name/co/coq-lsp/package.nix
Date: Fri, 19 Sep 2025 08:14:48 +0000
Message-ID: <444262.patch.4f645afaebfc@nixpkgs.nixlore.dev>
In-Reply-To: <444262@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262/commits/4f645afaebfc37dc036fb1aa591eb0d1fcb70d36
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/co/coq-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
index a8455b2bc39b..9f0124a262e6 100644
--- a/pkgs/by-name/co/coq-lsp/package.nix
+++ b/pkgs/by-name/co/coq-lsp/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Language Server Protocol implementation for Coq";
     longDescription = ''
       coq-lsp is a Language Server Protocol (LSP) implementation for the Coq
