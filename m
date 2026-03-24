From: "JaideAirblade" <mail@jaidechan.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readest: fix Login by adding glib-networking
Date: Tue, 24 Mar 2026 06:05:02 +0000
Message-ID: <502940.patch.ec5fa03f61ca@nixpkgs.nixlore.dev>
In-Reply-To: <502940@nixpkgs.nixlore.dev>
References: <502940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502940/commits/ec5fa03f61ca59de55543ea8a33db7b9e4d73e60
X-GitHub-Login: JaideAirblade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index d443c523d059..1f4447c3b3f1 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -12,6 +12,7 @@
   gtk3,
   librsvg,
   openssl,
+  glib-networking,
   autoPatchelfHook,
   lib,
   nix-update-script,
@@ -83,6 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk3
     librsvg
     openssl
+    glib-networking
     # TTS
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
