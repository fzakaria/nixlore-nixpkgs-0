From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggml: 0.29.0 -> 1.0.0
Date: Tue, 24 Nov 2026 05:48:11 +0000
Message-ID: <592431.patch.acce303e8dd5@nixpkgs.nixlore.dev>
In-Reply-To: <592431@nixpkgs.nixlore.dev>
References: <592431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592431/commits/acce303e8dd5f499a2de6180aa50032072759ff3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggml/package.nix b/pkgs/by-name/gg/ggml/package.nix
index 071e2169e32a..b2ce3d647cbf 100644
--- a/pkgs/by-name/gg/ggml/package.nix
+++ b/pkgs/by-name/gg/ggml/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ggml";
-  version = "0.29.0";
+  version = "1.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "ggml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C/DHJ9cPJfUJyn1pl/8hWb2yIVpT4StiJg2vhxE/bGI=";
+    hash = "sha256-USFSV1NpPJ+8h/d+mIjnNKTw7X+LDS7n1Fw1MpLf6SE=";
   };
 
   # The cmake package does not handle absolute CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR
