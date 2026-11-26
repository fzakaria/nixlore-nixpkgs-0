From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/93] obs-studio-plugins.obs-stroke-glow-shadow: v1.5.2 -> v1.6.1
Date: Thu, 26 Nov 2026 10:36:52 +0000
Message-ID: <593545.patch.5f3b42240617@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/5f3b42240617a68c63d1dbbb3c2485d0d7c8335c
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-stroke-glow-shadow.nix  | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
index 911767f180df..83df36750ead 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
@@ -8,23 +8,18 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-stroke-glow-shadow";
-  version = "v1.5.2";
+  version = "v1.6.1";
 
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-stroke-glow-shadow";
     rev = version;
-    hash = "sha256-+2hb4u+6UG7IV9pAvPjp4wvDYhYnxe98U5QQjUcdD/k=";
+    hash = "sha256-h0AYCN0BhOi2jtmFXAMdarl/D55I4sR/mlVip9NgeJ4=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postFixup = ''
-    rm -rf $out/obs-plugins
-    rm -rf $out/data
-  '';
-
   meta = {
     description = "OBS plugin to provide efficient Stroke, Glow, and Shadow effects on masked sources";
     homepage = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow";
