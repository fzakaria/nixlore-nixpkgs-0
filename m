From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/56] fluxer-app-proxy: fix main program
Date: Wed, 14 Oct 2026 17:10:44 +0000
Message-ID: <574069.patch.ed8a1e507543@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/ed8a1e5075431a1432fd45c15a10aec7c4fc8012
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/app-proxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index f0caa3da8b2e..07a21f8da35a 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -144,6 +144,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = [ lib.maintainers.strangeglyph ];
     # Execution note:
     # set FLUXER_STATIC_DIR=$out/share/fluxer-app-proxy
-    mainProgram = "fluxer-app-proxy";
+    mainProgram = "fluxer_app_proxy";
   };
 })
