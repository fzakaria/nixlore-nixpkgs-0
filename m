From: "Ivan Kovalev" <ivan4kovalev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/cloudflare-ddns: add module to module-list
Date: Sat, 22 Nov 2025 11:49:01 +0000
Message-ID: <463976.patch.42d49b51de31@nixpkgs.nixlore.dev>
In-Reply-To: <463976@nixpkgs.nixlore.dev>
References: <463976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463976/commits/42d49b51de317f1062acfa79e5e5e732b3027ba1
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 196871d14b22..70ac9882958b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1123,6 +1123,7 @@
   ./services/networking/chisel-server.nix
   ./services/networking/cjdns.nix
   ./services/networking/clatd.nix
+  ./services/networking/cloudflare-ddns.nix
   ./services/networking/cloudflare-dyndns.nix
   ./services/networking/cloudflare-warp.nix
   ./services/networking/cloudflared.nix
