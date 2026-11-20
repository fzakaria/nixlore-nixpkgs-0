From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmg: 0.9.0 -> 0.9.1
Date: Fri, 20 Nov 2026 10:12:15 +0000
Message-ID: <590796.patch.d002127b4a10@nixpkgs.nixlore.dev>
In-Reply-To: <590796@nixpkgs.nixlore.dev>
References: <590796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590796/commits/d002127b4a1098c7bee78eb4791da70a581dbbc5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/rm/rmg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index b0349fdbdb46..425fd65d78b2 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -16,6 +16,7 @@
   pkg-config,
   qt6Packages,
   sdl3,
+  sdl3-net,
   speexdsp,
   vulkan-headers,
   vulkan-loader,
@@ -30,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7ULpuecg8n5AEpWEYIln2SQV6CsGKMyO9ZHT71bDcIg=";
+    hash = "sha256-Fp9++r5Z3UgvrR6Ts0ysSNsXPOetYn5vPIYuKx2T8g0=";
   };
 
   nativeBuildInputs = [
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libusb1
     minizip
     sdl3
+    sdl3-net
     speexdsp
     vulkan-headers
     vulkan-loader
