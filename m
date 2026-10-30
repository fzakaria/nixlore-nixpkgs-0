From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: fix freeze on startup
Date: Fri, 30 Oct 2026 02:48:26 +0000
Message-ID: <580784.patch.f1fa4f0f9845@nixpkgs.nixlore.dev>
In-Reply-To: <580784@nixpkgs.nixlore.dev>
References: <580784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580784/commits/f1fa4f0f9845576878625690ec1b49ca462e1f0e
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 21d77ed98fca..9194b5e91392 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -78,6 +78,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
   ];
 
   buildNoDefaultFeatures = true;
