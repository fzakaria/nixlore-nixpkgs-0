From: "Mike Kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! nixos/tailscale-service: init Tailscale Service configuration module
Date: Thu, 27 Nov 2025 06:44:23 +0000
Message-ID: <465512.patch.cb93561a25ef@nixpkgs.nixlore.dev>
In-Reply-To: <465512@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512/commits/cb93561a25efeaf9c9e9ce92f6547670dae08124
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0e27de7945bf..8cd582dc69f5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1381,6 +1381,7 @@
   ./services/networking/syncthing.nix
   ./services/networking/tailscale-auth.nix
   ./services/networking/tailscale-derper.nix
+  ./services/networking/tailscale-services.nix
   ./services/networking/tailscale.nix
   ./services/networking/tayga.nix
   ./services/networking/tcpcrypt.nix
