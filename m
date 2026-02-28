From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nginx/tailscale-auth: drop phaer from maintainers
Date: Sat, 28 Feb 2026 11:06:55 +0000
Message-ID: <495164.patch.aeee8e3030e5@nixpkgs.nixlore.dev>
In-Reply-To: <495164@nixpkgs.nixlore.dev>
References: <495164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495164/commits/aeee8e3030e52c44fe5ed25964c1284b0285348b
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/tailscale-auth.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
index 7529e6258fd2..09ddc3fffc56 100644
--- a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
+++ b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
@@ -105,6 +105,6 @@ in
     });
   };
 
-  meta.maintainers = with maintainers; [ phaer ];
+  meta.maintainers = [ ];
 
 }
