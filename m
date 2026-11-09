From: "mugiwarix" <mugiwarix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: fix build
Date: Mon, 09 Nov 2026 17:07:43 +0000
Message-ID: <585583.patch.7e8d8f17904e@nixpkgs.nixlore.dev>
In-Reply-To: <585583@nixpkgs.nixlore.dev>
References: <585583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585583/commits/7e8d8f17904e111ddd319419520616bf77fa78d9
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 1a4c8be11028..6481ef72de88 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -12,6 +12,7 @@
   libaom,
   libopus,
   libpulseaudio,
+  libsodium,
   libva,
   libvdpau,
   libvpx,
@@ -135,6 +136,7 @@ flutter329.buildFlutterApplication rec {
     libaom
     libopus
     libpulseaudio
+    libsodium
     libva
     libvdpau
     libvpx
