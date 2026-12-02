From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.obs-stroke-glow-shadow: drop v prefix from version
Date: Wed, 02 Dec 2026 22:19:27 +0000
Message-ID: <596831.patch.e1506d1e76ca@nixpkgs.nixlore.dev>
In-Reply-To: <596831@nixpkgs.nixlore.dev>
References: <596831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596831/commits/e1506d1e76ca74168f9e19adf2432cc73ec77c51
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-stroke-glow-shadow.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
index 83df36750ead..f3b5048465b8 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-stroke-glow-shadow";
-  version = "v1.6.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-stroke-glow-shadow";
-    rev = version;
+    tag = "v${version}";
     hash = "sha256-h0AYCN0BhOi2jtmFXAMdarl/D55I4sR/mlVip9NgeJ4=";
   };
 
