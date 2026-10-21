From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-bilibili-stream: 2.1.5 -> 2.1.6
Date: Wed, 21 Oct 2026 08:44:05 +0000
Message-ID: <576741.patch.1f0c7033db52@nixpkgs.nixlore.dev>
In-Reply-To: <576741@nixpkgs.nixlore.dev>
References: <576741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576741/commits/1f0c7033db52eb4092d5a6455440ab1576326719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-bilibili-stream.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
index d1b4f0777ad0..ca53e2fd961b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-bilibili-stream";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "Zarosmm";
     repo = "obs-bilibili-stream";
     tag = finalAttrs.version;
-    hash = "sha256-cFIPbOHhafsH1YLV8wqnRZF+df3K/cEWP6h6KuZsqNc=";
+    hash = "sha256-WcoAqlBq45y3M4krx5hFeuNCxI88GsP287RBHmzEp5E=";
   };
 
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  # https://github.com/Zarosmm/obs-bilibili-stream/blob/2.1.5/CMakePresets.json#L12-L15
+  # https://github.com/Zarosmm/obs-bilibili-stream/blob/2.1.6/CMakePresets.json#L12-L15
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_FRONTEND_API" true)
     (lib.cmakeBool "ENABLE_QT" true)
