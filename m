From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simplenote: add missing desktopName
Date: Wed, 11 Mar 2026 11:13:29 +0000
Message-ID: <498806.patch.147944a023c9@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806/commits/147944a023c9d8006e7698ec2a9d5723aed4be6f
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplenote/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index e5d00d23171b..f711f1b9b0ab 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -38,6 +38,7 @@ appimageTools.wrapType2 {
   desktopItems = [
     (makeDesktopItem {
       name = pname;
+      desktopName = "Simplenote";
       exec = pname;
       icon = "simplenote";
       genericName = "Note Taking Application";
