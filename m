From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] monado: drop openhmd input
Date: Wed, 05 Nov 2025 21:23:19 +0000
Message-ID: <458945.patch.660919e821d9@nixpkgs.nixlore.dev>
In-Reply-To: <458945@nixpkgs.nixlore.dev>
References: <458945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458945/commits/660919e821d94cdb625fba4ec113e2fd95683515
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openhmd has been unmaintained for years
---
 pkgs/by-name/mo/monado/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 34feeb6da8ea..bcdcd92a7a3d 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -36,7 +36,6 @@
   nix-update-script,
   onnxruntime,
   opencv4,
-  openhmd,
   openvr,
   orc,
   pcre2,
@@ -126,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     onnxruntime
     opencv4
-    openhmd
     openvr
     orc
     pcre2
