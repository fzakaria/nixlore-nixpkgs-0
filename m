From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] kodi.packages.kodi-platform: 17.1 -> 20250416
Date: Fri, 03 Oct 2025 07:58:07 +0000
Message-ID: <448168.patch.8b0014749778@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/8b0014749778ed371c2bec6abcd0ba846c0de633
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/kodi-platform/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/kodi-platform/default.nix b/pkgs/applications/video/kodi/addons/kodi-platform/default.nix
index 855538367d9b..0b4682ce94e3 100644
--- a/pkgs/applications/video/kodi/addons/kodi-platform/default.nix
+++ b/pkgs/applications/video/kodi/addons/kodi-platform/default.nix
@@ -6,15 +6,15 @@
   libcec_platform,
   tinyxml,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "kodi-platform";
-  version = "17.1";
+  version = "20250416";
 
   src = fetchFromGitHub {
     owner = "xbmc";
     repo = "kodi-platform";
-    rev = "c8188d82678fec6b784597db69a68e74ff4986b5";
-    sha256 = "1r3gs3c6zczmm66qcxh9mr306clwb3p7ykzb70r3jv5jqggiz199";
+    rev = "kodiplatform-${version}";
+    sha256 = "sha256-W9V6O+YmH2U7xyEvWgS30sHBlIqGaaIt9jKgJ4ePNbY=";
   };
 
   nativeBuildInputs = [ cmake ];
