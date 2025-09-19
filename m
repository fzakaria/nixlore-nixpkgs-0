From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/by-name/co/coq-lsp/package.nix
Date: Fri, 19 Sep 2025 08:14:46 +0000
Message-ID: <444262.patch.2893d17e0310@nixpkgs.nixlore.dev>
In-Reply-To: <444262@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262/commits/2893d17e0310569f91f23536c79764e7237fc855
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/co/coq-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
index eaba021a8402..df342dd10c6d 100644
--- a/pkgs/by-name/co/coq-lsp/package.nix
+++ b/pkgs/by-name/co/coq-lsp/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "coq-lsp";
   version = "0.2.3";
 
