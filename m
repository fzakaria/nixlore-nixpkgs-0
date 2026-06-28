From: "Diffumist" <git@diffumist.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.mediastreamer2: add libsm to propagatedBuildInputs
Date: Sun, 28 Jun 2026 13:36:40 +0000
Message-ID: <536307.patch.93263c0068f2@nixpkgs.nixlore.dev>
In-Reply-To: <536307@nixpkgs.nixlore.dev>
References: <536307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536307/commits/93263c0068f20064b9bf8f980f2e5b5fd32f1535
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/linphone/mediastreamer2/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
index f4f3561ecd3e..cc90b0138a50 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
@@ -5,6 +5,7 @@
   glew,
   gsm,
   lib,
+  libsm,
   libx11,
   libxext,
   libopus,
@@ -47,6 +48,7 @@ mkLinphoneDerivation (finalAttrs: {
 
     ffmpeg_4
     glew
+    libsm
     libx11
     libxext
     libpulseaudio
