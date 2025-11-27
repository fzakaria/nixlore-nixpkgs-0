From: "Mike Kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/tailscale-service: Add dan-theriault to maintainers list
Date: Thu, 27 Nov 2025 06:44:22 +0000
Message-ID: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
In-Reply-To: <465512@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512/commits/a43a31d2774eb94a4fd6491f74075a2dc997a7f4
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dan maintains tailscale-auth as well.
---
 nixos/modules/services/networking/tailscale-services.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
index dd8502ef3174..c42d80c7a2f5 100644
--- a/nixos/modules/services/networking/tailscale-services.nix
+++ b/nixos/modules/services/networking/tailscale-services.nix
@@ -182,6 +182,7 @@ let
 in
 {
   meta.maintainers = with maintainers; [
+    dan-theriault
     kusold
   ];
 
