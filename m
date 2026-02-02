From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: update test import
Date: Mon, 02 Feb 2026 03:27:25 +0000
Message-ID: <486147.patch.0e1e6cc841aa@nixpkgs.nixlore.dev>
In-Reply-To: <486147@nixpkgs.nixlore.dev>
References: <486147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486147/commits/0e1e6cc841aa7a65f04935f6b31135242da36a66
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `stalwart` module refactored as part of https://github.com/NixOS/nixpkgs/pull/481815 resulted in rename of `../stalwart/stalwart-mail-config.nix` to `../stalwart/stalwart-config.nix`
---
 nixos/tests/nextcloud/with-mail.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nextcloud/with-mail.nix b/nixos/tests/nextcloud/with-mail.nix
index 24f1ef283056..0a193ce76076 100644
--- a/nixos/tests/nextcloud/with-mail.nix
+++ b/nixos/tests/nextcloud/with-mail.nix
@@ -57,7 +57,7 @@ runTest (
       stalwart =
         { pkgs, ... }:
         {
-          imports = [ ../stalwart/stalwart-mail-config.nix ];
+          imports = [ ../stalwart/stalwart-config.nix ];
 
           networking.firewall.allowedTCPPorts = [ 587 ];
 
