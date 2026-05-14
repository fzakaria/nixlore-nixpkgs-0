From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseeffects-legacy: fix build
Date: Thu, 14 May 2026 10:15:47 +0000
Message-ID: <520063.patch.e931463c8836@nixpkgs.nixlore.dev>
In-Reply-To: <520063@nixpkgs.nixlore.dev>
References: <520063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520063/commits/e931463c8836ebc8c70a30f0806bd323173f21aa
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseeffects-legacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulseeffects-legacy/package.nix b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
index 9e9c88885247..086b9b150435 100644
--- a/pkgs/by-name/pu/pulseeffects-legacy/package.nix
+++ b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
@@ -26,7 +26,7 @@
   libsndfile,
   libebur128,
   rnnoise,
-  boost,
+  boost187,
   dbus,
   fftwFloat,
   calf,
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
     libsamplerate
     libsndfile
     rnnoise
-    boost
+    boost187
     dbus
     fftwFloat
     zita-convolver
