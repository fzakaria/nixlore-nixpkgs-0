From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] libraop: 0-unstable-2026-02-09 -> 0-unstable-2026-02-20
Date: Fri, 27 Mar 2026 03:07:51 +0000
Message-ID: <503933.patch.0efce508f347@nixpkgs.nixlore.dev>
In-Reply-To: <503933@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933/commits/0efce508f347e1393595a57c63aa7094e8e3de1f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
index 036cc1e311da..580213bc0865 100644
--- a/pkgs/by-name/li/libraop/package.nix
+++ b/pkgs/by-name/li/libraop/package.nix
@@ -16,16 +16,16 @@ let
 in
 stdenv.mkDerivation {
   pname = "libraop";
-  version = "0-unstable-2026-02-09";
+  version = "0-unstable-2026-02-20";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "libraop";
     # we try to closely match the commit used in the last music-assistant release from
     # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
-    rev = "f49284282ea4ea740d07fabc230b4182f8c69a74";
+    rev = "df3c055674c147eeaa9307b7d554b9d46ed6418a";
     fetchSubmodules = true;
-    hash = "sha256-m1ll5vRZx4d/5IWCG24yY/SWEIIz2k/iU84vQKHlCdo=";
+    hash = "sha256-zD1DggBQjbiD7B/u0hmogXj8NhrzYgVXMyzvHkaM4Hg=";
   };
 
   patches = [
