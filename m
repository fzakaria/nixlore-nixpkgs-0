From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broadcom-bt-firmware: set sourceProvenance
Date: Thu, 20 Nov 2025 11:56:27 +0000
Message-ID: <463454.patch.2737dfb4153d@nixpkgs.nixlore.dev>
In-Reply-To: <463454@nixpkgs.nixlore.dev>
References: <463454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463454/commits/2737dfb4153dbbd9cbb9e2e19ec1671f83aff9cd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broadcom-bt-firmware/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/br/broadcom-bt-firmware/package.nix b/pkgs/by-name/br/broadcom-bt-firmware/package.nix
index 2824fd6330f4..dc53849c9a13 100644
--- a/pkgs/by-name/br/broadcom-bt-firmware/package.nix
+++ b/pkgs/by-name/br/broadcom-bt-firmware/package.nix
@@ -48,5 +48,6 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ zraexy ];
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
 }
