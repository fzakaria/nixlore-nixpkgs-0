From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.43-unstable-2026-11-25 -> 0.0.44-unstable-2026-12-07
Date: Mon, 07 Dec 2026 20:16:28 +0000
Message-ID: <598910.patch.4b59e51c01d2@nixpkgs.nixlore.dev>
In-Reply-To: <598910@nixpkgs.nixlore.dev>
References: <598910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598910/commits/4b59e51c01d22fda1d5eb9fe4219aa02756398ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 0a349d40c9f8..5f3fa8464bc6 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -49,19 +49,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpcs3";
-  version = "0.0.43-unstable-2026-11-25";
+  version = "0.0.44-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "RPCS3";
     repo = "rpcs3";
-    rev = "0ca5eb0efe50ec4e8aa07892ab86d57842246eb4";
+    rev = "22cd02d67cdbf9ad204a6b89f90e83d2dd4d0594";
     postCheckout = ''
       cd $out/3rdparty
       git submodule update --init \
         fusion/fusion asmjit/asmjit yaml-cpp/yaml-cpp SoundTouch/soundtouch stblib/stb \
         feralinteractive/feralinteractive wolfssl/wolfssl
     '';
-    hash = "sha256-kYgtZlhtC8VhNU+y/RDuaBOaPl4zewgFQd9IzsC5sqA=";
+    hash = "sha256-RPViX3Ve0TKgG7fE1RXCJRSFQj3pJUBglUChrY3FIeU=";
   };
 
   passthru.updateScript = nix-update-script {
