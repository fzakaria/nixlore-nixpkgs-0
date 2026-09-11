From: "Amr Hamdi" <77435073+Ag1O1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlp: fix small typo
Date: Fri, 11 Sep 2026 19:37:28 +0000
Message-ID: <562376.patch.f4a01482fa55@nixpkgs.nixlore.dev>
In-Reply-To: <562376@nixpkgs.nixlore.dev>
References: <562376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562376/commits/f4a01482fa55978c208127a4d971b7da1ab22fa7
X-GitHub-Login: Ag1O1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tlp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 58d6a4f8e569..faf4d18b503e 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -27,7 +27,7 @@ in
       };
 
       pd = {
-        enable = lib.mkEnableOption "the power-rofiles-daemon like DBus interface for TLP";
+        enable = lib.mkEnableOption "the power-profiles-daemon like DBus interface for TLP";
 
         package = lib.mkPackageOption pkgs "tlp-pd" { };
       };
