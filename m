From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggml: 1.0.0 -> 1.1.1
Date: Fri, 04 Dec 2026 04:15:52 +0000
Message-ID: <597330.patch.aca15bd89329@nixpkgs.nixlore.dev>
In-Reply-To: <597330@nixpkgs.nixlore.dev>
References: <597330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597330/commits/aca15bd8932988a2f3e853940019e06c461dfbde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggml/package.nix b/pkgs/by-name/gg/ggml/package.nix
index b2ce3d647cbf..b6d5296c38f8 100644
--- a/pkgs/by-name/gg/ggml/package.nix
+++ b/pkgs/by-name/gg/ggml/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ggml";
-  version = "1.0.0";
+  version = "1.1.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "ggml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-USFSV1NpPJ+8h/d+mIjnNKTw7X+LDS7n1Fw1MpLf6SE=";
+    hash = "sha256-ojZTJv0nbzk6iYvFfyxj5Cq2LBpB/xkxMbhTFWAdMHo=";
   };
 
   # The cmake package does not handle absolute CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR
