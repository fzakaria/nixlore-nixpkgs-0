From: "blaobla" <35721724+blaobla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestion from @felbinger
Date: Tue, 19 May 2026 09:07:22 +0000
Message-ID: <521877.patch.02ce1b0dd607@nixpkgs.nixlore.dev>
In-Reply-To: <521877@nixpkgs.nixlore.dev>
References: <521877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521877/commits/02ce1b0dd607ad57fc9641539d084a10dbc1a8ea
X-GitHub-Login: blaobla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 nixos/modules/services/networking/hysteria.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
index 0a9ba7102fc9..ade94b3c1c90 100644
--- a/nixos/modules/services/networking/hysteria.nix
+++ b/nixos/modules/services/networking/hysteria.nix
@@ -12,8 +12,7 @@ in
 {
   meta.maintainers = with lib.maintainers; [ blaobla ];
 
-  options = {
-    services.hysteria = with lib; {
+  options.services.hysteria = {
       enable = mkEnableOption "Hysteria proxy service";
 
       package = mkPackageOption pkgs "hysteria" { };
