From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singular: re-enable docs builds on darwin
Date: Sat, 01 Aug 2026 04:22:26 +0000
Message-ID: <547966.patch.d12f525d0d5f@nixpkgs.nixlore.dev>
In-Reply-To: <547966@nixpkgs.nixlore.dev>
References: <547966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547966/commits/d12f525d0d5f50a5fdc48d845703c73897ed7b68
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/singular/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
index 630de742d1eb..780159176e9c 100644
--- a/pkgs/by-name/si/singular/package.nix
+++ b/pkgs/by-name/si/singular/package.nix
@@ -26,8 +26,7 @@
   latex2html,
   texinfo,
   texliveSmall,
-  # Error: while running example drawTropicalCurve from d2t_singular/tropical_lib.doc:610
-  enableDocs ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
+  enableDocs ? true,
 }:
 
 stdenv.mkDerivation rec {
