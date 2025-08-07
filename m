From: "n0099" <n@n0099.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: change doc of `services.nginx.virtualHosts.<name>.listenAddresses`
Date: Thu, 07 Aug 2025 09:47:36 +0000
Message-ID: <431706.patch.2f8910403919@nixpkgs.nixlore.dev>
In-Reply-To: <431706@nixpkgs.nixlore.dev>
References: <431706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431706/commits/2f8910403919a1647ceb9fc9057ecbdda2483a54
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to clarify `enableIPv6` is inherited from `networking`: https://github.com/NixOS/nixpkgs/blob/ce01daebf8489ba97bd1609d185ea276efdeb121/nixos/modules/services/web-servers/nginx/default.nix#L40
---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index ac30a88c860f..0ec7be568f6f 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -99,7 +99,7 @@ with lib;
         Compared to `listen` this only sets the addresses
         and the ports are chosen automatically.
 
-        Note: This option overrides `enableIPv6`
+        Note: This option overrides `networking.enableIPv6`
       '';
       default = [ ];
       example = [
