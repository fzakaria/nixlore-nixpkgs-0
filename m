From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-vertical-canvas: 1.6.6 -> 1.6.7
Date: Thu, 29 Oct 2026 06:07:22 +0000
Message-ID: <580393.patch.9036d6bda41e@nixpkgs.nixlore.dev>
In-Reply-To: <580393@nixpkgs.nixlore.dev>
References: <580393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580393/commits/9036d6bda41e05787c85af032b77a2980695a090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-vertical-canvas.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
index 0821e30bb937..7722f4c041bf 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-vertical-canvas";
-  version = "1.6.6";
+  version = "1.6.7";
 
   src = fetchFromGitHub {
     owner = "Aitum";
     repo = "obs-vertical-canvas";
     rev = version;
-    hash = "sha256-FhO1jhD9AROEaXtEKOBPh7EfQ+Kkb4R7roGFyoqc+Ao=";
+    hash = "sha256-lZ55FQru8uhxgv7E2iU1v51chpu9SgkNlW1HgfWMpLA=";
   };
 
   nativeBuildInputs = [ cmake ];
