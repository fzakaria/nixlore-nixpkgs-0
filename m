From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi-ffmpeg-codecs: 0-unstable-2026-05-18 -> 0-unstable-2026-10-02
Date: Sat, 17 Oct 2026 11:04:51 +0000
Message-ID: <575213.patch.1772c8eca4a7@nixpkgs.nixlore.dev>
In-Reply-To: <575213@nixpkgs.nixlore.dev>
References: <575213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575213/commits/1772c8eca4a7c2bc5aca98b007a29079d83924d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
index 273ca478976f..4edfa258a835 100644
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -13,19 +13,19 @@ let
   # each platform and must be updated together. The actual version number requires unpacking the snap.
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_118.snap";
-      hash = "sha256-NYSbCLPCr2oxrVUokEC8g1BiZfIcQLaNKeMBkMNCsaI=";
+      url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_124.snap";
+      hash = "sha256-g/1fzpzHrLje6VAhYiaOVMRAMLB8JbrdWW6mU/C4HQo=";
     };
     aarch64-linux = fetchurl {
-      url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_119.snap";
-      hash = "sha256-ehepMMrt0GO9zoi40fFbO4sEQSgRJjbQax6efQnmF60=";
+      url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_125.snap";
+      hash = "sha256-ySFLrNFUp5qXOJCCXvMZP7q6+ieEjQaGpKff4Y5pz2w=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "chromium-codecs-ffmpeg-extra";
 
-  version = "0-unstable-2026-05-18"; # Do not update by hand, use the update script
+  version = "0-unstable-2026-10-02"; # Do not update by hand, use the update script
 
   src = sources."${stdenv.hostPlatform.system}";
 
