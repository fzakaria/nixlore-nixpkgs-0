From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.43-unstable-2026-10-23 -> 0.0.43-unstable-2026-11-15
Date: Wed, 04 Nov 2026 08:28:59 +0000
Message-ID: <583094.patch.caa191371c1b@nixpkgs.nixlore.dev>
In-Reply-To: <583094@nixpkgs.nixlore.dev>
References: <583094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583094/commits/caa191371c1bd8440e3914310a1a14eb81885336
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 48f4de5e9a4f..2bdbafbab5af 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -49,19 +49,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpcs3";
-  version = "0.0.43-unstable-2026-10-23";
+  version = "0.0.43-unstable-2026-11-15";
 
   src = fetchFromGitHub {
     owner = "RPCS3";
     repo = "rpcs3";
-    rev = "1f2e2eb953eb87c548f317b16c68850ab9e4b9e1";
+    rev = "8d6b42e78adae5cc4685b45ecf2f370273e91810";
     postCheckout = ''
       cd $out/3rdparty
       git submodule update --init \
         fusion/fusion asmjit/asmjit yaml-cpp/yaml-cpp SoundTouch/soundtouch stblib/stb \
         feralinteractive/feralinteractive wolfssl/wolfssl
     '';
-    hash = "sha256-aHLAap3HPQcuUyKB/AyFEOtjW8r1gEKEjsJlNQ+XUIU=";
+    hash = "sha256-r9juwS2tYDvFBR9HYg34LvNM9ZeuGnrBcNJVeAnYqTM=";
   };
 
   passthru.updateScript = nix-update-script {
