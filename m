From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/webhook: change the description of the enable option to reflect the possibility of access management
Date: Thu, 12 Nov 2026 19:57:06 +0000
Message-ID: <587339.patch.9d92498f09c7@nixpkgs.nixlore.dev>
In-Reply-To: <587339@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339/commits/9d92498f09c7999fad51597255a123963e648706
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/webhook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index c2d40e29c66d..958142de2fc1 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -49,7 +49,7 @@ in
     services.webhook = {
       enable = mkEnableOption ''
         [Webhook](https://github.com/adnanh/webhook), a server written in Go that allows you to create HTTP endpoints (hooks),
-        which execute configured commands for any person or service that knows the URL
+        which execute configured commands for any person or service that knows the URL (and potentially a configured secret)
       '';
 
       package = mkPackageOption pkgs "webhook" { };
