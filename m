From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/56] fluxer-app-proxy: remove redundant nativeBuildInputs
Date: Wed, 14 Oct 2026 17:11:00 +0000
Message-ID: <574069.patch.2e7a411bff52@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/2e7a411bff5270bd9dccfbaa5b57a28230fe5ed5
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/app-proxy.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index 5f09567d180c..6ab776d76a00 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -4,7 +4,6 @@
   pnpm_11,
   cacert,
   cargo,
-  rustc,
   clang,
   lld,
   brotli,
@@ -70,11 +69,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpmConfigHook
     pkg-config
     cargo
-    rustc
     clang.cc
     lld
     brotli
-    rustPlatform.cargoSetupHook
     wasm-bindgen-cli
   ];
 
