From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] eden: fix license
Date: Sat, 05 Sep 2026 00:16:31 +0000
Message-ID: <560052.patch.b2d3ff657d52@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/b2d3ff657d52a96a796949ae0b4203ba7f076bb1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell this was just a typo. Upstream is pretty good
about having SPDX-License-Identifier tags, and a search revealed
none of Apple PSL.
---
 pkgs/by-name/ed/eden/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 74c0c2b0e608..230ca49c8b83 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -220,7 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
       cc0
 
       # Vendored/incorporated libs
-      apsl20
+      asl20
       llvm-exception
       lib.licenses.boost
       bsd2
