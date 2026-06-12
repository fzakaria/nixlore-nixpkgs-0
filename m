From: "Armin Mahdilou" <Armin.Mahdilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca-proxy: fix changelog
Date: Fri, 12 Jun 2026 21:13:39 +0000
Message-ID: <531154.patch.e513c288e0b1@nixpkgs.nixlore.dev>
In-Reply-To: <531154@nixpkgs.nixlore.dev>
References: <531154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531154/commits/e513c288e0b1b209d611eb09427bc2c38b6b3b3c
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Armin Mahdilou <Armin.Mahdilou@gmail.com>
---
 pkgs/by-name/al/alpaca-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alpaca-proxy/package.nix b/pkgs/by-name/al/alpaca-proxy/package.nix
index 9db4f78d4720..959a64a7867e 100644
--- a/pkgs/by-name/al/alpaca-proxy/package.nix
+++ b/pkgs/by-name/al/alpaca-proxy/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "HTTP forward proxy with PAC and NTLM authentication support";
     homepage = "https://github.com/samuong/alpaca";
-    changelog = "https://github.com/samuong/alpaca/releases/tag/v${finalAttrs.src.rev}";
+    changelog = "https://github.com/samuong/alpaca/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ _1nv0k32 ];
