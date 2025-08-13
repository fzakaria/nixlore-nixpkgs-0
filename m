From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lanraragi: update description
Date: Wed, 13 Aug 2025 21:57:30 +0000
Message-ID: <433505.patch.45e24e83c407@nixpkgs.nixlore.dev>
In-Reply-To: <433505@nixpkgs.nixlore.dev>
References: <433505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433505/commits/45e24e83c407929dbe8c4784d4b963ddf475ec37
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lanraragi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
index 82fb83f96bae..35e7e28e0308 100644
--- a/nixos/modules/services/web-apps/lanraragi.nix
+++ b/nixos/modules/services/web-apps/lanraragi.nix
@@ -23,7 +23,7 @@ in
       };
 
       openFirewall = lib.mkEnableOption "" // {
-        description = "Open ports in the firewall for the Radarr web interface.";
+        description = "Open ports in the firewall for LANraragi's web interface.";
       };
 
       passwordFile = lib.mkOption {
