From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pithos: unbreak on darwin
Date: Tue, 01 Dec 2026 13:00:44 +0000
Message-ID: <596097.patch.df6bf36a14c8@nixpkgs.nixlore.dev>
In-Reply-To: <596097@nixpkgs.nixlore.dev>
References: <596097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596097/commits/df6bf36a14c8b7168370a09e9086837146c8f441
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/pi/pithos/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pi/pithos/package.nix b/pkgs/by-name/pi/pithos/package.nix
index 2920adc74793..5b61fb336b9e 100644
--- a/pkgs/by-name/pi/pithos/package.nix
+++ b/pkgs/by-name/pi/pithos/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
   meson,
@@ -67,7 +66,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Pandora Internet Radio player for GNOME";
     mainProgram = "pithos";
     homepage = "https://pithos.github.io/";
