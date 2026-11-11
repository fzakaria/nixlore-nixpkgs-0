From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nvidia-modprobe: add cuda to meta.teams
Date: Wed, 11 Nov 2026 15:44:15 +0000
Message-ID: <586777.patch.3b248367398d@nixpkgs.nixlore.dev>
In-Reply-To: <586777@nixpkgs.nixlore.dev>
References: <586777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586777/commits/3b248367398dbd56ce3623bdbe84de8f7b8dd358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-modprobe/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
index 09cb4069254f..70d353da38cf 100644
--- a/pkgs/by-name/nv/nvidia-modprobe/package.nix
+++ b/pkgs/by-name/nv/nvidia-modprobe/package.nix
@@ -46,5 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.GaetanLepage ];
+    teams = [ lib.teams.cuda ];
   };
 })
