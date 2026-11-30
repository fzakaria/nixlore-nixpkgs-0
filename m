From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-scene-as-transition: 1.1.1 -> 1.3.1
Date: Mon, 30 Nov 2026 02:03:30 +0000
Message-ID: <595327.patch.ab8f6a3c0902@nixpkgs.nixlore.dev>
In-Reply-To: <595327@nixpkgs.nixlore.dev>
References: <595327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595327/commits/ab8f6a3c0902ac32c875a9da2891c9e1d61c8ea9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-scene-as-transition.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
index 70288d750863..3cf98ca9b7d1 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-scene-as-transition";
-  version = "1.1.1";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
-    owner = "andilippi";
-    repo = "obs-scene-as-transition";
-    rev = "v${version}";
-    hash = "sha256-qeiJR68MqvhpzvY7yNnR6w77SvavlZTdbnGBWrd7iZM=";
+    owner = "StreamUPTips";
+    repo = "obs-streamup-scene-as-transition";
+    tag = version;
+    hash = "sha256-98ny0ohfpJHAvXUoHcGGBKtmuO/n7NTwO0hbnSFjDn0=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "OBS Studio plugin that will allow you to use a Scene as a transition";
-    homepage = "https://github.com/andilippi/obs-scene-as-transition";
+    homepage = "https://github.com/StreamUPTips/obs-streamup-scene-as-transition";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Plus;
     inherit (obs-studio.meta) platforms;
