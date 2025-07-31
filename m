From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.steam-launcher: 3.5.1 -> 3.7.11
Date: Thu, 31 Jul 2025 09:07:15 +0000
Message-ID: <429788.patch.fbb403579b2e@nixpkgs.nixlore.dev>
In-Reply-To: <429788@nixpkgs.nixlore.dev>
References: <429788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429788/commits/fbb403579b2e35a439cd9a8718caec9852d03146
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/steam-launcher/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/steam-launcher/default.nix b/pkgs/applications/video/kodi/addons/steam-launcher/default.nix
index d5e3bd6a5e40..a8af5ff4dc13 100644
--- a/pkgs/applications/video/kodi/addons/steam-launcher/default.nix
+++ b/pkgs/applications/video/kodi/addons/steam-launcher/default.nix
@@ -11,13 +11,13 @@
 buildKodiAddon {
   pname = "steam-launcher";
   namespace = "script.steam.launcher";
-  version = "3.5.1";
+  version = "3.7.11";
 
   src = fetchFromGitHub rec {
     owner = "teeedubb";
     repo = owner + "-xbmc-repo";
-    rev = "d5cea4b590b0ff08ac169b757946b7cb5145b983";
-    sha256 = "sha256-arBMMOoHQuHRcJ7eXD1jvA45Svei7c0srcBZkdAzqY0=";
+    rev = "8d0972909c3f1d0cd9e435e77f8b1f59314d52f0";
+    sha256 = "IYxl6X20qcnr1D/pNMOKBW9FfH9cXYon4Qi+wd7EvtI=";
   };
 
   propagatedBuildInputs = [
