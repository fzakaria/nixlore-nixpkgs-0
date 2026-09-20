From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seadrive-gui: 3.0.24 -> 3.0.26
Date: Sun, 20 Sep 2026 04:57:35 +0000
Message-ID: <565133.patch.19036a0292ae@nixpkgs.nixlore.dev>
In-Reply-To: <565133@nixpkgs.nixlore.dev>
References: <565133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565133/commits/19036a0292ae2ad3d5ff6bb3e0dcae6024a2f5fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
index 49174e621fc0..c9a7d34d3c4b 100644
--- a/pkgs/by-name/se/seadrive-gui/package.nix
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seadrive-gui";
-  version = "3.0.24";
+  version = "3.0.26";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seadrive-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Oz1eervLKIE4dUVtFnIIsokZYIt8RYLBj6sesqoPDHo=";
+    hash = "sha256-i/AsCqEsxDbGGenwUk/uAqf/VTrdM9UUMfPSMQ/pLAM=";
   };
 
   # Fix cmake modernization warning.
