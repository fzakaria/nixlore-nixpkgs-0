From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.osmc-skin: fix build
Date: Sat, 16 May 2026 15:47:10 +0000
Message-ID: <520989.patch.7b90c9612bfd@nixpkgs.nixlore.dev>
In-Reply-To: <520989@nixpkgs.nixlore.dev>
References: <520989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520989/commits/7b90c9612bfdc2fdc1d1ae1cb76cc7f3d784e1f8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/osmc-skin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/addons/osmc-skin/default.nix b/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
index 3a00631e900b..507f18ca6034 100644
--- a/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
+++ b/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
@@ -6,7 +6,7 @@
 buildKodiAddon rec {
   pname = "osmc-skin";
   namespace = "skin.osmc";
-  version = "21.1.1";
+  version = "21.2.1";
 
   src = fetchFromGitHub {
     owner = "osmc";
