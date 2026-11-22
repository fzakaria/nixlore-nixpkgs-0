From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpegthumbnailer: 2.4.1 -> 2.4.2
Date: Sun, 22 Nov 2026 17:19:31 +0000
Message-ID: <591787.patch.efe9ae69270a@nixpkgs.nixlore.dev>
In-Reply-To: <591787@nixpkgs.nixlore.dev>
References: <591787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591787/commits/efe9ae69270aa3be048fb407445807c9c159f9c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffmpegthumbnailer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
index 93584ca07dce..420def1d2077 100644
--- a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
+++ b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ffmpegthumbnailer";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "dirkvdb";
     repo = "ffmpegthumbnailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LvurrguCs/NOs4pZ+zbvWFGJ25pYeKO9vblfwEtC/LE=";
+    hash = "sha256-dRZQPws0iBzO/nMHCZYuO02VRkoAFUWebq9B43beYvY=";
   };
 
   nativeBuildInputs = [
