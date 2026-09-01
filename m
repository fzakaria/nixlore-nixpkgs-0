From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.advanced-scene-switcher: 1.36.1 -> 1.37.2
Date: Tue, 01 Sep 2026 22:03:39 +0000
Message-ID: <558927.patch.3601c0401c25@nixpkgs.nixlore.dev>
In-Reply-To: <558927@nixpkgs.nixlore.dev>
References: <558927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558927/commits/3601c0401c25be5cb7b893bc3b2bf7974cb20d82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/advanced-scene-switcher/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
index 707f9316d157..d1816d41db83 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "advanced-scene-switcher";
-  version = "1.36.1";
+  version = "1.37.2";
 
   src = fetchFromGitHub {
     owner = "WarmUpTill";
     repo = "SceneSwitcher";
     rev = version;
-    hash = "sha256-padrHEGUtgXV0ee5mgIHSLHjh+6npL/vZAEJ8nARML0=";
+    hash = "sha256-7WEQOFTuaf9TgAzArQ226AZFfVexodn+wmOF7UwvBoU=";
   };
 
   nativeBuildInputs = [
