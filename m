From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-devices-udev-rules: 1.0.0.61-unstable-2026-04-16 -> 0-unstable-2026-04-16
Date: Sun, 10 May 2026 22:15:51 +0000
Message-ID: <518868.patch.6afafa2c6e0b@nixpkgs.nixlore.dev>
In-Reply-To: <518868@nixpkgs.nixlore.dev>
References: <518868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518868/commits/6afafa2c6e0b24e83a0b7cbb8815c171b99d2adf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-devices-udev-rules/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steam-devices-udev-rules/package.nix b/pkgs/by-name/st/steam-devices-udev-rules/package.nix
index b84491ff06d7..f093e73102dc 100644
--- a/pkgs/by-name/st/steam-devices-udev-rules/package.nix
+++ b/pkgs/by-name/st/steam-devices-udev-rules/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "steam-devices-udev-rules";
-  version = "1.0.0.61-unstable-2026-04-16";
+  version = "0-unstable-2026-04-16";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
