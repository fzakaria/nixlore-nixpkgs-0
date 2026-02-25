From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: build by wlroots 0.18
Date: Wed, 25 Feb 2026 15:25:15 +0000
Message-ID: <494068.patch.f0a53cbe9e12@nixpkgs.nixlore.dev>
In-Reply-To: <494068@nixpkgs.nixlore.dev>
References: <494068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494068/commits/f0a53cbe9e1207c96d48071d002118810d4dc63b
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 8c2e8e005ebd..0627d0b65bc5 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -42,7 +42,7 @@
   glslang,
   hwdata,
   stb,
-  wlroots_0_17,
+  wlroots_0_18,
   libdecor,
   lcms,
   lib,
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
   ]
   ++ lib.optionals enableExecutable (
-    wlroots_0_17.buildInputs
+    wlroots_0_18.buildInputs
     ++ [
       # gamescope uses a custom wlroots branch
       libxcomposite
