From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radarr: fix "UsetNet" typo in module description
Date: Tue, 16 Jun 2026 08:05:07 +0000
Message-ID: <532226.patch.9f4d9438c1b9@nixpkgs.nixlore.dev>
In-Reply-To: <532226@nixpkgs.nixlore.dev>
References: <532226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532226/commits/9f4d9438c1b9b532dad7c79b2600c7eda0bfba67
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/services/misc/servarr/radarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/servarr/radarr.nix b/nixos/modules/services/misc/servarr/radarr.nix
index a394dacc5e31..bf722b4e0d39 100644
--- a/nixos/modules/services/misc/servarr/radarr.nix
+++ b/nixos/modules/services/misc/servarr/radarr.nix
@@ -11,7 +11,7 @@ in
 {
   options = {
     services.radarr = {
-      enable = lib.mkEnableOption "Radarr, a UsetNet/BitTorrent movie downloader";
+      enable = lib.mkEnableOption "Radarr, a Usenet/BitTorrent movie downloader";
 
       package = lib.mkPackageOption pkgs "radarr" { };
 
