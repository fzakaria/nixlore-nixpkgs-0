From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] stats: use binary wrapper
Date: Wed, 15 Jul 2026 21:24:03 +0000
Message-ID: <542371.patch.add26bef597c@nixpkgs.nixlore.dev>
In-Reply-To: <542371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371/commits/add26bef597c742aa33002701888d3116b00832d
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index d951e6aff0e2..2504a6be8597 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -5,7 +5,7 @@
   leveldb,
   perl,
   actool,
-  makeWrapper,
+  makeBinaryWrapper,
   rcodesign,
   nix-update-script,
 }:
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     swift
     perl
     actool
-    makeWrapper
+    makeBinaryWrapper
     rcodesign
   ];
 
