From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] shadowsocks-v2ray-plugin: fix version date
Date: Fri, 07 Aug 2026 01:26:24 +0000
Message-ID: <550063.patch.b6ff1f98ac35@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/b6ff1f98ac353f5d4bdb2cf71723f815fc91a0f7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadowsocks/v2ray-plugin/commit/e9af1cdd2549d528deb20a4ab8d61c5fbe51f306 was made at 2024-11-02
---
 pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
index 616f1208bf54..2a880d41189a 100644
--- a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "shadowsocks-v2ray-plugin";
-  version = "1.3.2-unstable-2025-09-05";
+  version = "1.3.2-unstable-2024-11-02";
 
   src = fetchFromGitHub {
     owner = "shadowsocks";
