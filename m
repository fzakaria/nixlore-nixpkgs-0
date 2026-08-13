From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: pin ffmpeg to 8
Date: Thu, 13 Aug 2026 08:47:47 +0000
Message-ID: <552212.patch.b42f6f7412e3@nixpkgs.nixlore.dev>
In-Reply-To: <552212@nixpkgs.nixlore.dev>
References: <552212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552212/commits/b42f6f7412e374f0c38b9c93a982a0aa76f9e207
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonlight-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 0ff24a291319..1eef83cedaf7 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -8,7 +8,7 @@
   vulkan-headers,
   SDL2,
   SDL2_ttf,
-  ffmpeg,
+  ffmpeg_8,
   libopus,
   libplacebo,
   openssl,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     SDL2_ttf
-    ffmpeg
+    ffmpeg_8
     libopus
     libplacebo
     qt6.qtdeclarative
