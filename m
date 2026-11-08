From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: add gst-plugins-good to buildInputs
Date: Sun, 08 Nov 2026 03:44:33 +0000
Message-ID: <584821.patch.fe981b42a2f0@nixpkgs.nixlore.dev>
In-Reply-To: <584821@nixpkgs.nixlore.dev>
References: <584821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584821/commits/fe981b42a2f01f88b80beeaa63f7491e9f95a132
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index e1a93d8d9501..b20c3d37887e 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -78,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
   ];
 
   buildNoDefaultFeatures = true;
