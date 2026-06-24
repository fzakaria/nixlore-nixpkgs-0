From: "Raphael Borun Das Gupta" <jj@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-hoot: partially under LGPL v3 or later
Date: Wed, 24 Jun 2026 20:53:14 +0000
Message-ID: <535072.patch.00326c11b66f@nixpkgs.nixlore.dev>
In-Reply-To: <535072@nixpkgs.nixlore.dev>
References: <535072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535072/commits/00326c11b66f4ba5a9958ec5685471a6a27d1bb4
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hoot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index 6849a75af93a..5ad9b2776c0f 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Scheme to WebAssembly compiler backend for GNU Guile and a general purpose WASM toolchain";
     homepage = "https://codeberg.org/spritely/hoot";
-    license = lib.licenses.asl20;
+    license = with lib.licenses; [
+      asl20
+      lgpl3Plus
+    ];
     maintainers = with lib.maintainers; [ jinser ];
     platforms = lib.platforms.unix;
     mainProgram = "hoot";
