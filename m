From: "JaideAirblade" <mail@jaidechan.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] readest: fix Login by adding glib-networking
Date: Fri, 03 Apr 2026 15:47:48 +0000
Message-ID: <506326.patch.ddbf3fc44b9c@nixpkgs.nixlore.dev>
In-Reply-To: <506326@nixpkgs.nixlore.dev>
References: <506326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506326/commits/ddbf3fc44b9cce8cb9790e1186a7141f449550dd
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 38f4a137501b..cf251e75e1b1 100644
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
