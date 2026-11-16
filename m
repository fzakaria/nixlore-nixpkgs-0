From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpisp: make it linux-only
Date: Mon, 16 Nov 2026 15:17:25 +0000
Message-ID: <589059.patch.19a0682f8a7c@nixpkgs.nixlore.dev>
In-Reply-To: <589059@nixpkgs.nixlore.dev>
References: <589059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589059/commits/19a0682f8a7ceedf4f22ab0abecb862fd2713530
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpisp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpisp/package.nix b/pkgs/by-name/li/libpisp/package.nix
index 01f247bf2650..dd348dd84725 100644
--- a/pkgs/by-name/li/libpisp/package.nix
+++ b/pkgs/by-name/li/libpisp/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/raspberrypi/libpisp";
     description = "Helper library to generate run-time configuration for the Raspberry Pi ISP (PiSP), consisting of the Frontend and Backend hardware components";
     license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
