From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golly: 5.0 -> 5.1
Date: Sun, 15 Nov 2026 12:55:24 +0000
Message-ID: <588586.patch.6eed3dc2fa41@nixpkgs.nixlore.dev>
In-Reply-To: <588586@nixpkgs.nixlore.dev>
References: <588586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588586/commits/6eed3dc2fa41d6a8f218de3bf96888d95b88104c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/golly/package.nix b/pkgs/by-name/go/golly/package.nix
index c18df599c950..c39a98037397 100644
--- a/pkgs/by-name/go/golly/package.nix
+++ b/pkgs/by-name/go/golly/package.nix
@@ -13,10 +13,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "golly";
-  version = "5.0";
+  version = "5.1";
 
   src = fetchurl {
-    hash = "sha256-WDXN5CgVP5uEC6lKQ1nlyybrMC56wBoJfNf1pcgwNhE=";
+    hash = "sha256-E953LHTJmKvzdLx0Vf2WbkYnCg5y17q38KjLMz0dnD8=";
     url = "mirror://sourceforge/project/golly/golly/golly-${finalAttrs.version}/golly-${finalAttrs.version}-src.tar.gz";
   };
 
