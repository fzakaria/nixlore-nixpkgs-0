From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.set-misc: 0.33 -> 0.34
Date: Mon, 03 Aug 2026 01:37:33 +0000
Message-ID: <548637.patch.2dd542bfd3e8@nixpkgs.nixlore.dev>
In-Reply-To: <548637@nixpkgs.nixlore.dev>
References: <548637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548637/commits/2dd542bfd3e8121122cfcc7eefc9364dc270d4b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/set-misc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/set-misc/package.nix b/pkgs/servers/http/nginx/modules/set-misc/package.nix
index 0f299ad65240..2fb1c10c2d41 100644
--- a/pkgs/servers/http/nginx/modules/set-misc/package.nix
+++ b/pkgs/servers/http/nginx/modules/set-misc/package.nix
@@ -8,13 +8,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "set-misc";
-  version = "0.33";
+  version = "0.34";
 
   src = fetchFromGitHub {
     owner = "openresty";
     repo = "set-misc-nginx-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jMMj3Ki1uSfQzagoB/O4NarxPjiaF9YRwjSKo+cgMxo=";
+    hash = "sha256-2QHidYeKCELkWAdXwmMq9DsirK7I06gbsUVz6uJy+CI=";
   };
 
   passthru.tests.nginx = nginx.override {
