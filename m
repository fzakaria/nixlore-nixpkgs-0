From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.43-unstable-2026-11-15 -> 0.0.43-unstable-2026-11-25
Date: Fri, 27 Nov 2026 19:39:32 +0000
Message-ID: <594320.patch.00ce4473903c@nixpkgs.nixlore.dev>
In-Reply-To: <594320@nixpkgs.nixlore.dev>
References: <594320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594320/commits/00ce4473903c0a665b3331e6915eecaf012586da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 2bdbafbab5af..823320bcddd3 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -49,19 +49,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpcs3";
-  version = "0.0.43-unstable-2026-11-15";
+  version = "0.0.43-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "RPCS3";
     repo = "rpcs3";
-    rev = "8d6b42e78adae5cc4685b45ecf2f370273e91810";
+    rev = "0ca5eb0efe50ec4e8aa07892ab86d57842246eb4";
     postCheckout = ''
       cd $out/3rdparty
       git submodule update --init \
         fusion/fusion asmjit/asmjit yaml-cpp/yaml-cpp SoundTouch/soundtouch stblib/stb \
         feralinteractive/feralinteractive wolfssl/wolfssl
     '';
-    hash = "sha256-r9juwS2tYDvFBR9HYg34LvNM9ZeuGnrBcNJVeAnYqTM=";
+    hash = "sha256-kYgtZlhtC8VhNU+y/RDuaBOaPl4zewgFQd9IzsC5sqA=";
   };
 
   passthru.updateScript = nix-update-script {
