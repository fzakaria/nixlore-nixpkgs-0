From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] obs-studio-plugins.obs-move-transition: 3.2.1 -> 3.2.1-unstable-2026-10-04
Date: Thu, 08 Oct 2026 17:27:32 +0000
Message-ID: <571804.patch.5d42673750ec@nixpkgs.nixlore.dev>
In-Reply-To: <571804@nixpkgs.nixlore.dev>
References: <571804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571804/commits/5d42673750ec42227daed2f976b08e6b7296ff9e
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-move-transition.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
index 99c40bc5fe1b..41e682744f26 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
@@ -6,15 +6,15 @@
   obs-studio,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "obs-move-transition";
-  version = "3.2.1";
+  version = "3.2.1-unstable-2026-10-04";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-move-transition";
-    rev = version;
-    sha256 = "sha256-YA66qSCchZbA5TowOqn1FNvAtPzxREIChVJleoaImxk=";
+    rev = "64590490d87d93cc03baf0b35b90709468d9fb03";
+    hash = "sha256-GOXNUwA2ASzDHMjsXSdUYQzqOtEBwmrr3oz5TXueKjY=";
   };
 
   nativeBuildInputs = [ cmake ];
