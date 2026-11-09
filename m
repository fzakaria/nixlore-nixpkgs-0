From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iproute2: 7.2.0 -> 7.3.0
Date: Mon, 09 Nov 2026 16:51:16 +0000
Message-ID: <585573.patch.09a7f53dcbc7@nixpkgs.nixlore.dev>
In-Reply-To: <585573@nixpkgs.nixlore.dev>
References: <585573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585573/commits/09a7f53dcbc7843699f1e70c1c8cd5aae05d8ee8
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 4af83097e105..2c4e4c0f5720 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iproute2";
-  version = "7.2.0";
+  version = "7.3.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/net/iproute2/iproute2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TC+hJMLPCv18o00e6sumugSKVvY3Tiqrk9r729TuqcA=";
+    hash = "sha256-XBeJ0pC7oEimE17Rq4GwQC3Q+1KNHxQhdlxCsfw9Yok=";
   };
 
   postPatch = ''
